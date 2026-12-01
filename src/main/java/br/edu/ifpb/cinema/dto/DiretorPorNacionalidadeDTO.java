package br.edu.ifpb.cinema.dto;

public class DiretorPorNacionalidadeDTO {
    private String nomeNacionalidade;
    private Long totalDiretores;

    public DiretorPorNacionalidadeDTO() {}

    public String getNomeNacionalidade() { return nomeNacionalidade; }
    public void setNomeNacionalidade(String nomeNacionalidade) { this.nomeNacionalidade = nomeNacionalidade; }

    public Long getTotalDiretores() { return totalDiretores; }
    public void setTotalDiretores(Long totalDiretores) { this.totalDiretores = totalDiretores; }
}