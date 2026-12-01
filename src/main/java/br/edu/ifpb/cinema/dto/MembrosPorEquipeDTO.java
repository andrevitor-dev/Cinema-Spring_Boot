package br.edu.ifpb.cinema.dto;

public class MembrosPorEquipeDTO {
    private Integer idEquipe;
    private String tipoEquipe;
    private Long totalMembros;

    public Integer getIdEquipe() { return idEquipe; }
    public void setIdEquipe(Integer idEquipe) { this.idEquipe = idEquipe; }

    public String getTipoEquipe() { return tipoEquipe; }
    public void setTipoEquipe(String tipoEquipe) { this.tipoEquipe = tipoEquipe; }

    public Long getTotalMembros() { return totalMembros; }
    public void setTotalMembros(Long totalMembros) { this.totalMembros = totalMembros; }
}