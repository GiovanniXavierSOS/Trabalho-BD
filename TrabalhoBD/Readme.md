**Giovanni Xavier Davila N15**

**Sistema de gerenciamento de biblioteca escolar:**  
 Para controlar o empréstimo, quem emprestou, quando, quando precisa devolver, livros disponíveis, etc.  
 Feito pra evitar atrasos, perder livros, controlar mais quem pegou e quem não pegou, pra conseguir cobrar dos alunos que não devolvem a tempo.

**Tabelas e entidades:**  
 Livros: Armazena informações importantes sobre os livros, tipo, se estão disponíveis, titulo, ibsn e id de livro  
 Alunos: Guarda coisas como id do aluno, turma e nome  
Emprestimos: Tem coisas como a data no qual foi feito o empréstimo, data de devolução e multa  
Autores: Têm informação sobre os escritores, como nome e nacionalidade.  
Editoras: tem coisas como o ID da editora, o nome e onde ela se localiza.  
Categoria: Gêneros dos livros, id, nome, classificação indicativa..

**Relacionamentos:**  
Livro-Autor (N para N):  
Um livro pode ter vários autores  
Um autor pode escrever vários livros

Livro-Editora (N para 1\)  
Muitos livros podem ser da mesma editora  
Cada livro tem apenas uma editora

Livro-Categoria (N para 1\)  
Muitos livros podem estar na mesma categoria  
Cada livro tem uma categoria principal

Aluno-Empréstimo (1 para N)  
Um aluno pode ter vários empréstimos  
Cada empréstimo pertence a um único aluno

Livro-Empréstimo (1 para N)  
Um livro pode ser emprestado várias vezes  
Cada empréstimo refere-se a um único livro

Consultas:  
1 \- Mostrar Todos os Livros  
SELECT \* FROM livros;  
 Pra que serve: Lista todos os livros que tem no sistema, mostrando id, título, ISBN e qual editora publicou.

2 \- Ver Quem Escreveu Cada Livro  
SELECT l.titulo, a.nome AS autor  
FROM livros l  
JOIN livro\_autor la ON l.id\_livro \= la.id\_livro   
JOIN autores a ON la.id\_autor \= a.id\_autor;  
 Pra que serve: Mostra o nome dos autores junto com os livros que eles escreveram.

3 \- Livros Que tão Emprestados Agora  
SELECT u.nome AS quem\_pegou, l.titulo AS livro, e.data\_emprestimo  
FROM emprestimos e  
JOIN usuarios u ON e.id\_usuario \= u.id\_usuario  
JOIN livros l ON e.id\_livro \= l.id\_livro  
WHERE e.status \= 'ativo';  
Pra que serve: Diz quais livros tão emprestados no momento e quem pegou.

4 \- Contar Quantos Empréstimos Cada Pessoal Já Fez  
sql  
SELECT u.nome, COUNT(e.id\_emprestimo) AS total\_emprestados  
FROM usuarios u  
LEFT JOIN emprestimos e ON u.id\_usuario \= e.id\_usuario  
GROUP BY u.nome;  
Pra que serve: Mostra um ranking de quem mais pegou livro emprestado.

5 \- Livros Novos primeiro  
SELECT titulo, ano\_publicacao   
FROM livros  
ORDER BY ano\_publicacao DESC;  
Pra que serve: Organiza os livros dos mais novos pros mais velhos.

6 \- Ver Livros de Cada Editora  
SELECT e.nome AS editora, GROUP\_CONCAT(l.titulo SEPARATOR ', ') AS livros  
FROM editoras e  
LEFT JOIN livros l ON e.id\_editora \= l.id\_editora  
GROUP BY e.nome;  
Pra que serve: Junta todos os livros que são da mesma editora numa lista.

