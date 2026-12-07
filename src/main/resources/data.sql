INSERT INTO game (img, title, price, platform)
SELECT seed.img, seed.title, seed.price, seed.platform
FROM (
    SELECT 'mario-switch-1.png' AS img, 'Super Mario Odyssey' AS title, 3999 AS price, 'Switch' AS platform
    UNION ALL SELECT 'loz-switch-2.jpg', 'The Legend of Zelda: Tears of the Kingdom', 4499, 'Switch'
    UNION ALL SELECT 'kirby-switch-3.jpg', 'Kirby and the Forgotten Land', 3499, 'Switch'
    UNION ALL SELECT 'spider-man-ps5-1.jpg', 'Marvel''s Spider-Man 2', 4999, 'PS5'
    UNION ALL SELECT 'dbz-sz-ps5-2.jpg', 'Dragon Ball: Sparking! ZERO', 4499, 'PS5'
    UNION ALL SELECT 'sxsg-ps5-3.webp', 'Sonic X Shadow Generations', 3499, 'PS5'
    UNION ALL SELECT 'fallout-xbox-1.jpg', 'Fallout 4', 1999, 'XBOX'
    UNION ALL SELECT 'lis-xbox-2.jpg', 'Life is Strange: Double Exposure', 2999, 'XBOX'
    UNION ALL SELECT 'mcd-xbox-3.jpg', 'Minecraft Dungeons', 1499, 'XBOX'
    UNION ALL SELECT 'bman-ps4-1.webp', 'Batman: Arkham Knight', 1499, 'PS4'
    UNION ALL SELECT 'gow-ps4-2.jpg', 'God of War', 1999, 'PS4'
    UNION ALL SELECT 'los-ps4-3.jpg', 'The Last of Us Part II', 2499, 'PS4'
    UNION ALL SELECT 'rdr2-pc-1.jpg', 'Red Dead Redemption 2', 3199, 'PC'
    UNION ALL SELECT 'got-pc-2.jpg', 'Ghost of Tsushima', 3999, 'PC'
    UNION ALL SELECT 'bmw-pc-3.jpg', 'Black Myth: Wukong', 3599, 'PC'
) AS seed
WHERE NOT EXISTS (SELECT 1 FROM game);
