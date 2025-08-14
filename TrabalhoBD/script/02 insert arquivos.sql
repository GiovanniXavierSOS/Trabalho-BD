INSERT INTO editoras (nome, cidade) VALUES
('Editora Arqueiro', 'São Paulo'),
('Companhia das Letras', 'Rio de Janeiro'),
('Martins Fontes', 'Belo Horizonte');

INSERT INTO autores (nome, nacionalidade) VALUES
('Clarice Lispector', 'Brasileira'),
('J.K. Rowling', 'Britânica'),
('Machado de Assis', 'Brasileira');

INSERT INTO livros (titulo, isbn, id_editora) VALUES
('A Hora da Estrela', '978-85-01-01234-5', 1),
('Harry Potter e a Pedra Filosofal', '978-85-325-1234-1', 2),
('Dom Casmurro', '978-85-7232-123-4', 3);

INSERT INTO usuarios (nome, matricula, telefone) VALUES
('Maria Silva', '20240001', '(11) 98765-4321'),
('João Santos', '20240002', '(21) 99876-5432');

INSERT INTO livro_autor (id_livro, id_autor) VALUES
(1, 1),  -- A Hora da Estrela → Clarice Lispector
(2, 2),  -- Harry Potter → J.K. Rowling
(3, 3);  -- Dom Casmurro → Machado de Assis

INSERT INTO emprestimos (id_livro, id_usuario, data_emprestimo, data_devolucao, status) VALUES
(1, 1, '2024-05-10 14:00:00', '2024-05-20 14:00:00', 'devolvido'),
(2, 2, '2024-05-15 10:30:00', NULL, 'ativo');