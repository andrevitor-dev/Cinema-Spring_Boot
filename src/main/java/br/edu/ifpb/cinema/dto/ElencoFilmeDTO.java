package br.edu.ifpb.cinema.dto;

public class ElencoFilmeDTO {
    private String tituloFilme;
    private String personagem;
    private String nomeAtor;
    private String nomeNacionalidade;

    public String getTituloFilme() { return tituloFilme; }
    public void setTituloFilme(String tituloFilme) { this.tituloFilme = tituloFilme; }

    public String getPersonagem() { return personagem; }
    public void setPersonagem(String personagem) { this.personagem = personagem; }

    public String getNomeAtor() { return nomeAtor; }
    public void setNomeAtor(String nomeAtor) { this.nomeAtor = nomeAtor; }

    public String getNomeNacionalidade() { return nomeNacionalidade; }
    public void setNomeNacionalidade(String nomeNacionalidade) { this.nomeNacionalidade = nomeNacionalidade; }
}