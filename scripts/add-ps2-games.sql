-- Run from the repository root with the Compose services running:
-- docker compose exec -T db psql -v ON_ERROR_STOP=1 -U disc -d disc_school < scripts/add-ps2-games.sql

INSERT INTO games (title, genre, condition, price_rub, stock, description) VALUES
    ('Gran Turismo 3: A-Spec', 'Гонки', 'good', 890, 2, 'Диск в коробке, на диске есть лёгкие следы использования.'),
    ('Burnout Revenge', 'Гонки', 'excellent', 1490, 1, 'Диск, коробка и оригинальный буклет.'),
    ('Need for Speed: Underground 2', 'Гонки', 'good', 1690, 3, 'Диск с оригинальной коробкой, без буклета.'),
    ('Tekken Tag Tournament', 'Файтинг', 'good', 1090, 2, 'Диск в оригинальной коробке.'),
    ('Virtua Fighter 4: Evolution', 'Файтинг', 'excellent', 1190, 1, 'Полный комплект, диск в отличном состоянии.'),
    ('Dead or Alive 2: Hardcore', 'Файтинг', 'good', 1290, 2, 'Диск и коробка, на коробке есть потёртости.'),
    ('Sly 2: Band of Thieves', 'Приключения', 'excellent', 1890, 1, 'Диск в оригинальной коробке с буклетом.'),
    ('Jak II', 'Приключения', 'good', 1390, 2, 'Оригинальный диск в коробке, без буклета.'),
    ('Prince of Persia: The Sands of Time', 'Приключения', 'good', 990, 3, 'Диск в коробке, есть небольшие следы использования.'),
    ('God of War II', 'Приключения', 'excellent', 2290, 1, 'Диск в отличном состоянии, коробка и буклет в комплекте.')
ON CONFLICT (title) DO NOTHING
RETURNING id, title;
