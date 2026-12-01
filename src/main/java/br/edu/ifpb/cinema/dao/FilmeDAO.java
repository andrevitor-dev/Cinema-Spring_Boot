package br.edu.ifpb.cinema.dao;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

import br.edu.ifpb.cinema.dto.ElencoFilmeDTO;
import br.edu.ifpb.cinema.dto.EstudioAcimaMediaDTO;
import br.edu.ifpb.cinema.dto.FilmeEstudioDTO;
import br.edu.ifpb.cinema.model.Filme;

@Repository
public class FilmeDAO {

    private final JdbcClient jdbcClient;

    public FilmeDAO(JdbcClient jdbcClient) {
        this.jdbcClient = jdbcClient;
    }

    public List<Filme> listar() {
        return this.jdbcClient.sql("SELECT id_filme, titulo, datalancamento, genero FROM filme")
                .query(Filme.class).list();
    }

    public Integer salvar(Filme filme) {
        return jdbcClient
                .sql("INSERT INTO filme (titulo, datalancamento, genero) VALUES (:titulo, :dataLancamento, :genero)")
                .param("titulo", filme.getTitulo())
                .param("dataLancamento", filme.getDataLancamento() != null ? Date.valueOf(filme.getDataLancamento()) : null)
                .param("genero", filme.getGenero())
                .update();
    }

    public Filme buscarPorId(Integer id) {
        String sql = "SELECT id_filme, titulo, datalancamento, genero FROM filme WHERE id_filme = :id";
        return jdbcClient.sql(sql)
                .param("id", id)
                .query(Filme.class)
                .optional()
                .orElse(null);
    }

    public void atualizar(Filme filme) {
        String sql = "UPDATE filme SET titulo = :titulo, datalancamento = :dataLancamento, genero = :genero WHERE id_filme = :idFilme";
        jdbcClient.sql(sql)
                .param("titulo", filme.getTitulo())
                .param("dataLancamento", filme.getDataLancamento() != null ? Date.valueOf(filme.getDataLancamento()) : null)
                .param("genero", filme.getGenero())
                .param("idFilme", filme.getIdFilme())
                .update();
    }

    public void deletar(Integer id) {
        jdbcClient.sql("DELETE FROM filme WHERE id_filme = :id")
                .param("id", id)
                .update();
    }

    // Cumpre o Req 1: INNER JOIN em 4 tabelas + 2 filtros com ILIKE no WHERE, retornando DTO
    public List<ElencoFilmeDTO> consultarElencoPorPersonagemENacionalidade(String personagem, String nacionalidade) {
        String filtroPersonagem = (personagem == null || personagem.isBlank()) ? "%%" : "%" + personagem.trim() + "%";
        String filtroNacionalidade = (nacionalidade == null || nacionalidade.isBlank()) ? "%%" : "%" + nacionalidade.trim() + "%";

        String sql = """
            SELECT f.titulo AS titulo_filme,
                   a.personagem,
                   at.nome AS nome_ator,
                   n.nome AS nome_nacionalidade
            FROM filme f
            INNER JOIN atua a ON f.id_filme = a.id_filme
            INNER JOIN ator at ON a.id_ator = at.id_ator
            INNER JOIN nacionalidade n ON at.id_nacionalidade = n.id_nacionalidade
            WHERE a.personagem ILIKE :personagem
              AND n.nome ILIKE :nacionalidade
            ORDER BY f.titulo ASC, at.nome ASC
            """;

        return jdbcClient.sql(sql)
                .param("personagem", filtroPersonagem)
                .param("nacionalidade", filtroNacionalidade)
                .query((rs, rowNum) -> {
                    ElencoFilmeDTO dto = new ElencoFilmeDTO();
                    dto.setTituloFilme(rs.getString("titulo_filme"));
                    dto.setPersonagem(rs.getString("personagem"));
                    dto.setNomeAtor(rs.getString("nome_ator"));
                    dto.setNomeNacionalidade(rs.getString("nome_nacionalidade"));
                    return dto;
                })
                .list();
    }

    // Cumpre o Req 3: combina INNER JOIN + LEFT JOIN + filtro no WHERE + ORDER BY, retornando DTO
    public List<FilmeEstudioDTO> consultarFilmesEEstudios(String genero) {
        String filtroGenero = (genero == null || genero.isBlank()) ? "%%" : "%" + genero.trim() + "%";

        String sql = """
            SELECT DISTINCT f.id_filme,
                   f.titulo,
                   f.datalancamento,
                   f.genero,
                   e.numero AS numero_estudio,
                   e.area AS area_estudio
            FROM filme f
            INNER JOIN dirige di ON f.id_filme = di.id_filme
            LEFT JOIN utiliza u ON f.id_filme = u.id_filme
            LEFT JOIN estudio e ON u.numero_estudio = e.numero
            WHERE f.genero ILIKE :genero
            ORDER BY f.titulo ASC, e.numero ASC
            """;

        return jdbcClient.sql(sql)
                .param("genero", filtroGenero)
                .query((rs, rowNum) -> {
                    FilmeEstudioDTO dto = new FilmeEstudioDTO();
                    dto.setIdFilme(rs.getInt("id_filme"));
                    dto.setTitulo(rs.getString("titulo"));
                    dto.setDataLancamento(rs.getObject("datalancamento", LocalDate.class));
                    dto.setGenero(rs.getString("genero"));
                    int numEst = rs.getInt("numero_estudio");
                    dto.setNumeroEstudio(rs.wasNull() ? null : numEst);
                    double areaEst = rs.getDouble("area_estudio");
                    dto.setAreaEstudio(rs.wasNull() ? null : areaEst);
                    return dto;
                })
                .list();
    }

    // Cumpre o Req 4: usa subconsulta com AVG pra filtrar estúdios acima da média, retornando DTO
    public List<EstudioAcimaMediaDTO> consultarEstudiosAcimaDaMedia() {
        String sql = """
            SELECT e.numero,
                   e.area
            FROM estudio e
            WHERE e.area > (
                SELECT AVG(e2.area)
                FROM estudio e2
            )
            ORDER BY e.area DESC
            """;

        return jdbcClient.sql(sql)
                .query((rs, rowNum) -> {
                    EstudioAcimaMediaDTO dto = new EstudioAcimaMediaDTO();
                    dto.setNumero(rs.getInt("numero"));
                    dto.setArea(rs.getDouble("area"));
                    return dto;
                })
                .list();
    }
}