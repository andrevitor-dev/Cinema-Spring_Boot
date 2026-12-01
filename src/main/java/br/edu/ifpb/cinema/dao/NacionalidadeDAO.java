package br.edu.ifpb.cinema.dao;

import java.util.List;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

import br.edu.ifpb.cinema.dto.EquipeFuncionarioDTO;
import br.edu.ifpb.cinema.dto.MembrosPorEquipeDTO;
import br.edu.ifpb.cinema.model.Nacionalidade;

@Repository
public class NacionalidadeDAO {

    private final JdbcClient jdbcClient;

    public NacionalidadeDAO(JdbcClient jdbcClient) {
        this.jdbcClient = jdbcClient;
    }

    public List<Nacionalidade> listar() {
        return this.jdbcClient.sql("SELECT id_nacionalidade, nome FROM nacionalidade")
                .query(Nacionalidade.class).list();
    }

    public Integer salvar(Nacionalidade nacionalidade) {
        return jdbcClient
                .sql("INSERT INTO nacionalidade (nome) VALUES (:nome)")
                .param("nome", nacionalidade.getNome())
                .update();
    }

    public void atualizar(Nacionalidade nacionalidade) {
        jdbcClient.sql("UPDATE nacionalidade SET nome = :nome WHERE id_nacionalidade = :id")
                .param("nome", nacionalidade.getNome())
                .param("id", nacionalidade.getIdNacionalidade())
                .update();
    }

    public void deletar(Integer id) {
        jdbcClient.sql("DELETE FROM nacionalidade WHERE id_nacionalidade = :id")
                .param("id", id)
                .update();
    }

    public Nacionalidade buscar(Integer id) {
        return jdbcClient
                .sql("SELECT id_nacionalidade, nome FROM nacionalidade WHERE id_nacionalidade = :id")
                .param("id", id)
                .query(Nacionalidade.class)
                .optional().orElse(null);
    }

    // Cumpre o Req 1 (equipes): INNER JOIN em 4 tabelas + 2 filtros com ILIKE + ORDER BY, retornando DTO
    public List<EquipeFuncionarioDTO> consultarEquipesEFuncionarios(String tipoEquipe, String funcao) {
        String filtroTipo = (tipoEquipe == null || tipoEquipe.isBlank()) ? "%%" : "%" + tipoEquipe.trim() + "%";
        String filtroFuncao = (funcao == null || funcao.isBlank()) ? "%%" : "%" + funcao.trim() + "%";

        String sql = """
            SELECT eq.id_equipe,
                   eq.tipo AS tipo_equipe,
                   f.titulo AS titulo_filme,
                   func.nome AS nome_funcionario,
                   i.funcao
            FROM equipe eq
            INNER JOIN filme f ON eq.id_filme = f.id_filme
            INNER JOIN integra i ON eq.id_equipe = i.id_equipe
            INNER JOIN funcionario func ON i.id_funcionario = func.id_funcionario
            WHERE eq.tipo ILIKE :tipoEquipe
              AND i.funcao ILIKE :funcao
            ORDER BY eq.id_equipe ASC, func.nome ASC
            """;

        return jdbcClient.sql(sql)
                .param("tipoEquipe", filtroTipo)
                .param("funcao", filtroFuncao)
                .query((rs, rowNum) -> {
                    EquipeFuncionarioDTO dto = new EquipeFuncionarioDTO();
                    dto.setIdEquipe(rs.getInt("id_equipe"));
                    dto.setTipoEquipe(rs.getString("tipo_equipe"));
                    dto.setTituloFilme(rs.getString("titulo_filme"));
                    dto.setNomeFuncionario(rs.getString("nome_funcionario"));
                    dto.setFuncao(rs.getString("funcao"));
                    return dto;
                })
                .list();
    }

    // Cumpre o Req 2 (equipes): LEFT JOIN + GROUP BY + COUNT + ORDER BY, retornando DTO
    public List<MembrosPorEquipeDTO> contarMembrosPorEquipe() {
        String sql = """
            SELECT eq.id_equipe,
                   eq.tipo AS tipo_equipe,
                   COUNT(i.id_funcionario) AS total_membros
            FROM equipe eq
            LEFT JOIN integra i ON eq.id_equipe = i.id_equipe
            GROUP BY eq.id_equipe, eq.tipo
            ORDER BY total_membros DESC, eq.tipo ASC
            """;

        return jdbcClient.sql(sql)
                .query((rs, rowNum) -> {
                    MembrosPorEquipeDTO dto = new MembrosPorEquipeDTO();
                    dto.setIdEquipe(rs.getInt("id_equipe"));
                    dto.setTipoEquipe(rs.getString("tipo_equipe"));
                    dto.setTotalMembros(rs.getLong("total_membros"));
                    return dto;
                })
                .list();
    }
}