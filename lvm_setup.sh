#!/bin/bash
# Скрипт для налаштування LVM (Завдання 1-3)

echo "Починаємо налаштування LVM..."

# 1. Створюємо фізичний том та групу томів
sudo pvcreate /dev/sdb
sudo vgcreate vg_lab /dev/sdb

# 2. Створюємо логічний том на весь вільний простір
sudo lvcreate -n lv_storage -l 100%FREE vg_lab

# 3. Форматуємо диск
sudo mkfs.ext4 /dev/vg_lab/lv_storage

# 4. Створюємо папку і монтуємо туди наш новий том
sudo mkdir -p /mnt/storage
sudo mount /dev/vg_lab/lv_storage /mnt/storage

# 5. Записуємо в fstab, щоб диск не зникав після перезавантаження
echo "/dev/vg_lab/lv_storage /mnt/storage ext4 defaults 0 0" | sudo tee -a /etc/fstab

echo "=== Успіх! Перевірка: ==="
df -h | grep storage
