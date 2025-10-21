#!/usr/bin/python3

import html
import re
import argparse

def main():
    parser = argparse.ArgumentParser(description='Processar mensagens de intenções.')
    parser.add_argument('input_file', help='Arquivo com o texto raw a ser processado')
    args = parser.parse_args()

    # Ler o conteúdo do arquivo
    with open(args.input_file, 'r', encoding='utf-8') as f:
        raw_text = f.read()

    intentions = re.findall(r"#HonestaMessage\n(.*?)\n@HonestaBot", raw_text, re.DOTALL)

    processed_intentions = []

    for intention in intentions:
        intention = html.unescape(intention)
        intention = intention.replace("-nwln-", "\n")

        if not intention.strip().lower().startswith("intenção anônima:"):
            if not re.match(r"&Nome:.*[\n]+Intenção: ", intention):
                intention = "&Intenção anônima: " + intention

        processed_intentions.append(intention)

    for processed in processed_intentions:
        print(processed)
        print("")

if __name__ == "__main__":
    main()
