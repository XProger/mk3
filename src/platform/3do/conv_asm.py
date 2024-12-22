import os
import re

def remove_comments(tokens):
    new_tokens = []
    for token in tokens:
        if token.startswith(';'):
            break
        new_tokens.append(token)
    return new_tokens

def conv_values(input_string):
    replace_str = lambda x: '0x' + x.group(1)
    input_string = re.sub(r'0([0-9A-Fa-f]+)[hH]', replace_str, input_string)
    input_string = re.sub(r'\b_([a-zA-Z0-9]+)', r'\1', input_string)
    return input_string.replace(' OR ', ' + ')

def conv(input_file, output_file, header):
    print('conv ' + input_file)

    with open(input_file, 'r') as file:
        lines = file.readlines()

    ret = []

    if header:
        ret.append('    AREA |C$$code|, CODE, READONLY\n')
        ret.append('|x$codeseg|\n\n')

    has_end = 0

    for line in lines:
        tab = 1
        tokens = remove_comments(line.split())

        if len(tokens) == 0:
            continue
            
        t = tokens[0].upper()

        if t == '_DATA':
            continue

        if t == 'INCLUDE':
            tokens[0] = 'INCLUDE'

        if len(tokens) == 2 and t == 'EXTRN':
            tokens[0] = 'IMPORT'
            tokens[1] = tokens[1].split(':')[0]
            if tokens[1][0] == '_':
                tokens[1] = tokens[1][1:]

        if len(tokens) == 2 and t == 'PUBLIC':
            tokens[0] = 'EXPORT'
            if tokens[1][0] == '_':
                tokens[1] = tokens[1][1:]

        if t == 'END':
            tokens[0] = '\n    END'
            tab = 0
            has_end = 1

        if t == 'DB':
            #assert len(tokens) == 2
            tokens = ['DCB', conv_values(' '.join(tokens[1:]))]

        if t == 'DW':
            #assert len(tokens) == 2
            tokens = ['DCW', conv_values(' '.join(tokens[1:]))]

        if t == 'DD':
            #assert len(tokens) == 2
            tokens = ['DCD', conv_values(' '.join(tokens[1:]))]

        if tokens[0].endswith(':'):
            if tokens[0][0] == '_':
                tokens[0] = tokens[0][1:]
            tokens[0] = '\n' + tokens[0][:-1]
            tab = 0

        if t == 'ALIGN':
            tokens[0] = '\n    ' + tokens[0]
            tab = 0

        if len(tokens) == 3 and tokens[1] == 'equ':
            tokens = [tokens[0], 'EQU', conv_values(tokens[2])]
            tab = 0
            
        if len(tokens) == 3 and tokens[1] == '=':
            tokens = [tokens[0], 'EQU', conv_values(tokens[2])]
            tab = 0

        if tab:
            tokens = ['   '] + tokens

        #print(tokens)

        ret.append(' '.join(tokens) + '\n')
        
    if not has_end:
        ret.append('\n    END')

    with open(output_file, 'w') as file:
        file.writelines(ret)

for root, _, files in os.walk('../../asm'):
    for file in files:
        ext = file.split('.')[-1]
        
        if file == 'context.asm': # skip manually converted code file
            continue
            
        header = (root == '../../asm') and (ext == 'asm')

        dir_path = root.replace('../../asm', 'asm')
        input_file = root + '/' + file
        output_file = dir_path + '/' + file
        os.makedirs(dir_path, exist_ok = True)
        conv(input_file, output_file, header)
