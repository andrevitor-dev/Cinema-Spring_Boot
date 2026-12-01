package br.edu.ifpb.cinema.dto;

import java.time.LocalDate;

public class FilmeEstudioDTO {
    private Integer idFilme;
    private String titulo;
    private LocalDate dataLancamento;
    private String genero;
    private Integer numeroEstudio;
    private Double areaEstudio;

    public Integer getIdFilme() { return idFilme; }
    public void setIdFilme(Integer idFilme) { this.idFilme = idFilme; }

    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }

    public LocalDate getDataLancamento() { return dataLancamento; }
    public void setDataLancamento(LocalDate dataLancamento) { this.dataLancamento = dataLancamento; }

    public String getGenero() { return genero; }
    public void setGenero(String genero) { this.genero = genero; }

    public Integer getNumeroEstudio() { return numeroEstudio; }
    public void setNumeroEstudio(Integer numeroEstudio) { this.numeroEstudio = numeroEstudio; }

    public Double getAreaEstudio() { return areaEstudio; }
    public void setAreaEstudio(Double areaEstudio) { this.areaEstudio = areaEstudio; }
}