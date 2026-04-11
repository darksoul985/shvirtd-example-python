# Задача 0

docker compose не установлен:

![[Pasted image 20260411142539.png]]

# Задача 1
fork репозитория: https://github.com:darksoul985/shvirtd-example-python.git
Создан файл Dockerfile.python https://github.com/darksoul985/shvirtd-example-python/blob/main/Dockerfile.python

# Задача 2
Отчет сканирования:
![[Pasted image 20260411143724.png]]![[Pasted image 20260411143757.png]]
![[Pasted image 20260411144007.png]]
![[Pasted image 20260411144033.png]]
# Задание 3
![[Pasted image 20260411172501.png]]

# Задача 4
![[Pasted image 20260411200645.png]]

# Задача 6
![[Pasted image 20260411202449.png]]

Находим в mainfest.json конфиг с порядком слоев в tar архиве
![[Pasted image 20260411213730.png]]
![[Pasted image 20260411213817.png]]
там указан порядок слоев, который и соответствует тому, который указывает dive, так как они расположены по порядку берем последний из архивов и получаем слой в котором лежит /bin/terraform:
![[Pasted image 20260411213456.png]]

# Задание 6.1
![[Pasted image 20260411215206.png]]