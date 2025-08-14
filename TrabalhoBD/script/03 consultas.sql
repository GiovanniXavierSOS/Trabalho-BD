SELECT l.titulo, a.nome AS autor
FROM livros l
JOIN livro_autor la ON l.id_livro = la.id_livro
JOIN autores a ON la.id_autor = a.id_autor;

SELECT u.nome AS usuario, l.titulo AS livro, e.data_emprestimo
FROM emprestimos e
JOIN usuarios u ON e.id_usuario = u.id_usuario
JOIN livros l ON e.id_livro = l.id_livro
WHERE e.status = 'ativo';

SELECT titulo, isbn
FROM livros
WHERE id_editora = 1;

SELECT u.nome, COUNT(e.id_emprestimo) AS total_emprestimos
FROM usuarios u
LEFT JOIN emprestimos e ON u.id_usuario = e.id_usuario
GROUP BY u.nome;