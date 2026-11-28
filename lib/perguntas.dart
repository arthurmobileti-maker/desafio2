class Pergunta {
  final String enunciado;
  final List<String> alternativas;
  final String correta;

  const Pergunta(this.enunciado, this.alternativas, this.correta);
}

const List<Pergunta> perguntas = [
  Pergunta(
    'Qual é a identidade secreta do Homem de Ferro?',
    ['Bruce Wayne', 'Tony Stark', 'Peter Parker', 'Steve Rogers'],
    'B',
  ),
  Pergunta(
    'Em qual saga aparece a frase "Que a Força esteja com você"?',
    ['Star Trek', 'Harry Potter', 'Star Wars', 'O Senhor dos Anéis'],
    'C',
  ),
  Pergunta(
    'Qual é o nome do bruxo que dá nome à saga escrita por J.K. Rowling?',
    ['Rony Weasley', 'Hermione Granger', 'Draco Malfoy', 'Harry Potter'],
    'D',
  ),
  Pergunta(
    'Qual personagem dos games é um encanador de boné vermelho?',
    ['Sonic', 'Link', 'Mario', 'Pac-Man'],
    'C',
  ),
  Pergunta(
    'Qual banda britânica era formada por John, Paul, George e Ringo?',
    ['Queen', 'The Beatles', 'Rolling Stones', 'Oasis'],
    'B',
  ),
  Pergunta(
    'Em "O Rei Leão", qual é o nome do filhote protagonista?',
    ['Simba', 'Mufasa', 'Nala', 'Scar'],
    'A',
  ),
];
