# Раздел 3 Ansible

Playbook, который:

1. Ставит Docker и его зависимости на целевой хост.
2. Добавляет текущего пользователя в группу `docker`.
3. Включает и запускает службу `docker`.
4. Собирает образ из `../section2`.
5. Запускает контейнер, ждёт завершения и проверяет, что код возврата 0.
6. Печатает результат `docker logs` через `ansible.builtin.debug`
   (доп. задание из ТЗ).

## Что нужно на управляющей машине

```bash
sudo apt-get install -y ansible
```

## Запуск на локалхосте

```bash
cd section3
ansible-playbook playbook.yml --ask-become-pass
```

`--ask-become-pass` нужен только если `sudo` требует пароль.

## Запуск на удалённом хосте

Поправьте `inventory.ini`, например:

```ini
[targets]
prod1 ansible_host=10.0.0.5 ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/id_rsa
```

И запустите ту же команду.

## Целевая ОС

Playbook рассчитан на Debian/Ubuntu (включая 22.04, 24.04).
Для других дистрибутивов задача `Fail if target is not Debian/Ubuntu family`
аккуратно прервёт выполнение.
