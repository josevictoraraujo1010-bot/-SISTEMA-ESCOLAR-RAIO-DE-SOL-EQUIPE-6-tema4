programa {
inteiro opcao
cadeia nomes[40]
real nota1[40],nota2[40]
logico notasCadastradas[40]
inteiro quantidade=0

funcao cadastrar(){
  cadeia nome
  se(quantidade<40){
  escreva("Digite o nome do aluno: ")
  leia(nome)
  se(nome==""){
  escreva("Nome do aluno inválido! Digite o nome novamente!\n")}
  senao{
  nomes[quantidade]=nome
  notasCadastradas[quantidade]=falso
  escreva("Aluno cadastrado com sucesso!\n")
  quantidade++  }
  }
  senao{
  escreva("Limite de 40 alunos atingido!\n")}
  }
funcao cadastrarNotas(inteiro posicao){
real n1,n2
escreva("Digite a primeira nota: ")
leia(n1)
escreva("Digite a segunda nota: ")
leia(n2)
se(n1<0 ou n1>10 ou n2<0 ou n2>10){
escreva("Nota inválida! As notas devem estar entre 0 e 10.\n")}
senao{
nota1[posicao]=n1
nota2[posicao]=n2
notasCadastradas[posicao]=verdadeiro
escreva("Notas cadastradas com sucesso!\n")}
}
funcao listarTurma(){
escreva("\nLista de alunos cadastrados:\n")
se(quantidade==0){
escreva("Nenhum aluno cadastrado!\n")}
senao{
para(inteiro i=0;i<quantidade;i++){
escreva(i+1," - ",nomes[i],"\n")}
}
}
funcao real calcularMedia(real n1,real n2){
real media
media=(n1+n2)/2
retorne media}
funcao inteiro buscarAluno(cadeia nomeBusca){
para(inteiro i=0;i<quantidade;i++){
se(nomes[i]==nomeBusca){
retorne i
}
}
retorne -1} 
funcao menu(){
faca{
escreva("\n☀️Olá! Seja Bem-Vindo ao Sistema Escolar Raio de Sol☀️\n")
escreva("----------------------------------------------\n")
escreva("serviços oferecidos: \n")
escreva("1-Cadastrar aluno(s)\n")
escreva("2-Cadastrar nota(s)\n")
escreva("3-Listar nomes dos alunos da turma\n")
escreva("4-Consultar média individual do aluno\n")
escreva("5-Consultar média geral da turma\n")
escreva("6-Buscar aluno\n")
escreva("7-Sair\n")
escreva("----------------------------------------------\n")
escreva("Escolha uma opção: ")
leia(opcao)
escolha(opcao){
caso 1:
cadastrar()
pare
caso 2:
se(quantidade==0){
escreva("Nenhum aluno cadastrado!\n")} 
senao{
inteiro aluno
escreva("Digite o número do aluno desejado:\n")
listarTurma()
leia(aluno)
se(aluno>=1 e aluno<=quantidade){
cadastrarNotas(aluno-1)}
senao{
escreva("Número de aluno inválido!\n")} }
pare
caso 3:
listarTurma()
pare
caso 4:
se(quantidade==0){
escreva("Nenhum aluno cadastrado!\n")}
senao{
inteiro aluno
real media
escreva("Digite o número do aluno desejado:\n")
listarTurma()
leia(aluno)
se(aluno>=1 e aluno<=quantidade){
se(notasCadastradas[aluno-1]==falso){
escreva("Esse aluno ainda não possui notas cadastradas no sistema!\n")}
senao{
media=calcularMedia(nota1[aluno-1],nota2[aluno-1])
escreva("Aluno: ",nomes[aluno-1],"\n")
escreva("Média individual: ",media,"\n")
se(media>=6){
escreva("Situação: aluno(a) Aprovado!\n")}
senao se(media>=4){
escreva("Situação: aluno(a) de Recuperação!\n")}
senao{
escreva("Situação: aluno(a) Reprovado!\n")} 
}
}
senao{
escreva("Número do aluno inválido!\n")}
}
pare
caso 5:
se(quantidade==0){
escreva("Nenhum aluno cadastrado!\n")}
senao{
real soma=0,mediaGeral
inteiro totalNotas=0
para(inteiro i=0;i<quantidade;i++){
se(notasCadastradas[i]==verdadeiro){
soma=soma+calcularMedia(nota1[i],nota2[i])
totalNotas++
}
}
se(totalNotas==0){
escreva("Nenhuma nota cadastrada!\n")}
senao{
mediaGeral=soma/totalNotas
escreva("Alunos com notas: ",totalNotas,"\n")
escreva("Média geral da turma: ",mediaGeral,"\n")}
}
pare
caso 6:
se(quantidade==0){
escreva("Nenhum aluno cadastrado!\n")}
senao{
cadeia busca
inteiro resultado
escreva("Digite o nome do aluno: ")
leia(busca)
resultado=buscarAluno(busca)
se(resultado!=-1){
escreva("Aluno encontrado: ",nomes[resultado])
se(notasCadastradas[resultado]==verdadeiro){
escreva(" | Média: ",calcularMedia(nota1[resultado],nota2[resultado]),"\n")}
senao{
escreva(" | Média: Ainda não cadastrada\n")}
}
senao{
escreva("Aluno não encontrado!\n")}
}
pare
caso 7:
escreva("Saindo do Sistema Escolar Raio de Sol...\n")
pare
caso contrario:
escreva("Opção inválida! Digite uma opção de 1 a 7.\n")
}
}enquanto(opcao!=7)
}
funcao inicio(){
menu()
}
}
