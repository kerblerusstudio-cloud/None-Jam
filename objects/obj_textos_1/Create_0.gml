

global.momento = "Creditos"
audio_stop_all();
por_musica = false;
dialogo = {
    texto: [
        "Dentro de cada ser existe uma luz",
        "Que só pode ser tocada com as duas mãos",
        "Ela não cria apenas brilho",
        "Ela muda completamente a pessoa",
        "E aos poucos, vai mesclando o que era certo e o que era errado",
        "E tudo começa a fazer sentido",
        "Essa é a [c_yellow]Vontade",
        "Ela não surge de uma escolha",
        "Ela nasce de uma atitude",
        "Quando a razão que o guia e o instinto que o protege se perdoam",
        "A Corrupção não vai embora...",
        "Ela se unifica em um ser só",
        "Este é",
        // drop e logo battle between yourself texto começa a rolar pra baixo
    ]
}; 

beats_dialogo = [ 9, 18, 24, 30, 40, 48, 54, 60, 66, 78, 84, 90, 94];

cria_dialogo(dialogo.texto)


creditos = [
    {titulo: "Equipe", nomes: ["Kerblerus Studio", "Rato.dev", "Fromearth.dev"]},
    {titulo: "PROGRAMAÇÃO", nomes: ["Logan"]},
    {titulo: "ARTE", nomes: ["Rato", "FromEarth"]},
    {titulo: "DESIGN DE PERSONAGENS", nomes: ["Rato", "FromEarth"]},
    {titulo: "DESIGN DE CENARIO", nomes: ["FromEarth"]},
    {titulo: "MÚSICA", nomes: ["VinnyAriel"]},
    {titulo: "DESIGN DE SOM", nomes: ["VinnyAriel"]},
    {titulo: "ROTEIRO", nomes: ["VinnyAriel","Logan"]},
    {titulo: "Playtest", nomes: ["Gontijo", "Minha mãe", "Felipe","Chico","Bella (meu cachorro)", "Login (Meu cachorro)", "Gamemaker",]},
    {titulo: "AGRADECIMENTOS ESPECIAIS", nomes: ["Necrofego", "Big rush","Kerblerus","SinoCiano", "Nlt Productions <3", "Cor vo", "Save manual (eu te amo)", "B. Andal (sla eu gosto dele)", "Gontijo"]},
    {titulo: "The Battle Between Yourself", nomes: [""]},
    {titulo: "OBRIGADO POR JOGAR", nomes: []},
    {titulo: ":)", nomes: []},
    {titulo: "Fica mais um pouco..", nomes: []},
    {titulo: "Quase la....", nomes: []}
];

y_creditos = 450;
velocidade_scroll = 1;
espacamento_titulo = 60;
espacamento_nome = 30;
espacamento_secao = 80;
    
creditos_acabaram = false;