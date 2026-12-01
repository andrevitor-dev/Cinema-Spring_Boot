package br.edu.ifpb.cinema.dto;

public class EquipeFuncionarioDTO {
    private Integer idEquipe;
    private String tipoEquipe;
    private String tituloFilme;
    private String nomeFuncionario;
    private String funcao;

    public Integer getIdEquipe() { return idEquipe; }
    public void setIdEquipe(Integer idEquipe) { this.idEquipe = idEquipe; }

    public String getTipoEquipe() { return tipoEquipe; }
    public void setTipoEquipe(String tipoEquipe) { this.tipoEquipe = tipoEquipe; }

    public String getTituloFilme() { return tituloFilme; }
    public void setTituloFilme(String tituloFilme) { this.tituloFilme = tituloFilme; }

    public String getNomeFuncionario() { return nomeFuncionario; }
    public void setNomeFuncionario(String nomeFuncionario) { this.nomeFuncionario = nomeFuncionario; }

    public String getFuncao() { return funcao; }
    public void setFuncao(String funcao) { this.funcao = funcao; }
}