# Comandos usados na análise de logs (Sprint 6, TripleTen)

# Tarefa 1: buscar requisições de IPs que começam com 233.201 (recursivo, em todos os arquivos)
cd ~/logs/2019/12
grep -R '^233.201'

# Tarefa 2: isolar erros 400 e 500 do dia 30/12/2019
mkdir bug1
mkdir bug1/events

# Todas as requisições com erro 400 ou 500 em main.txt
grep '[45]00' ~/logs/2019/12/apache_2019-12-30.txt > ~/bug1/main.txt

# Separar por tipo de erro
grep '400' ~/bug1/main.txt > ~/bug1/events/400.txt
grep '500' ~/bug1/main.txt > ~/bug1/events/500.txt

# Conferência: total de linhas, primeiras e últimas linhas
wc ~/bug1/events/400.txt
head -3 ~/bug1/events/400.txt
tail -3 ~/bug1/events/400.txt
