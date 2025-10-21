[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
# Scripts do "Pedidos de Oração"

Este repositório contém scripts para lidar com as respostas anonimizadas pelo @HonestaBot, no telegram. A princípio, as mensagens dele vem com caracteres desformatados, e os scripts foram criados para facilitar o processo de leitura e postagem das intenções de orações.


# Utilização
Basta Copiar as mensagens do BOT diretamente do telegram e executar o script `process-intentions-clipboard`.
`process_prayer_intentions.py` os formatará de acordo com os formatos: 

```txt
Nome: Lorem Ipsum
Intenção: dolor sit amet, consectetur adipiscing elit. Pellentesque sagittis eleifend ex, sed condimentum nisl aliquam eget. Pellentesque suscipit orci turpis, quis malesuada libero tincidunt sed. Maecenas convallis nunc neque, ut maximus neque hendrerit quis. In porta, nisl sit amet fringilla semper, odio turpis tempus diam, eu condimentum leo nisi ac erat. Integer quis auctor est, vel efficitur nisl. Nam mattis lorem lectus, in faucibus erat lacinia ut. Donec pretium molestie risus vitae posuere. Cras accumsan efficitur lorem quis dapibus. Phasellus laoreet dui id nisl convallis sollicitudin. Vestibulum ornare viverra malesuada. 

```


ou Então, em de forma anônima: 

```txt
Intenção Anônima:  Fusce tincidunt mauris vel varius dapibus. Nam ut semper dolor, a sollicitudin velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Integer non ornare turpis, ut lacinia lacus. Aliquam non dui nec ex rhoncus vehicula eu eget arcu. Praesent tellus lectus, gravida ac pellentesque nec, vulputate et augue. Donec nec augue urna. Sed nec dolor finibus, ultrices massa in, rhoncus turpis. Phasellus lacinia porta sem, nec ultrices lacus euismod ut. Maecenas elementum fermentum elit et finibus. Duis vulputate neque et dui porttitor egestas. Duis porta, libero non varius ultricies, massa magna ornare libero, et dapibus nisi sem at diam. Fusce porta, sem a vestibulum ultrices, ligula diam finibus magna, ac congue nulla mauris quis nisi. Aliquam erat volutpat. Curabitur vitae libero arcu. 
```


# To Do's
- [ ] Fazer o script não separar as intenções por "&", mas pelos termos chave: `Nome` e `Intenção Anônima`
- [ ] Novo bot kkkkkk
