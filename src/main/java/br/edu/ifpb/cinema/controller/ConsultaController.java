package br.edu.ifpb.cinema.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import br.edu.ifpb.cinema.dao.DiretorDAO;
import br.edu.ifpb.cinema.dao.FilmeDAO;
import br.edu.ifpb.cinema.dao.NacionalidadeDAO;

@Controller
@RequestMapping("/consultas")
public class ConsultaController {

    private final DiretorDAO diretorDAO;
    private final FilmeDAO filmeDAO;
    private final NacionalidadeDAO nacionalidadeDAO;

    public ConsultaController(DiretorDAO diretorDAO, FilmeDAO filmeDAO, NacionalidadeDAO nacionalidadeDAO) {
        this.diretorDAO = diretorDAO;
        this.filmeDAO = filmeDAO;
        this.nacionalidadeDAO = nacionalidadeDAO;
    }

    // Rota do Req 1 -> abre consultaReq1.html.
    @GetMapping("/req1-elenco-filme")
    public String req1ElencoFilme(
            @RequestParam(required = false) String personagem,
            @RequestParam(required = false) String nacionalidade,
            Model model) {
        model.addAttribute("personagem", personagem);
        model.addAttribute("nacionalidade", nacionalidade);
        model.addAttribute("resultados", filmeDAO.consultarElencoPorPersonagemENacionalidade(personagem, nacionalidade));
        return "consultaReq1";
    }

    // Rota do Req 2 -> abre consultaReq2.html.
    @GetMapping("/req2-diretores-nacionalidade")
    public String req2DiretoresNacionalidade(Model model) {
        model.addAttribute("resultados", diretorDAO.contarDiretoresPorNacionalidade());
        return "consultaReq2";
    }

    // Rota do Req 3 -> abre consultaReq3.html.
    @GetMapping("/req3-filmes-estudios")
    public String req3FilmesEstudios(
            @RequestParam(required = false) String genero,
            Model model) {
        model.addAttribute("genero", genero);
        model.addAttribute("resultados", filmeDAO.consultarFilmesEEstudios(genero));
        return "consultaReq3";
    }

    // Rota do Req 1 -> abre consultaReq1b.html
    @GetMapping("/req1-equipes-funcionarios")
    public String req1EquipesFuncionarios(
            @RequestParam(required = false) String tipoEquipe,
            @RequestParam(required = false) String funcao,
            Model model) {
        model.addAttribute("tipoEquipe", tipoEquipe);
        model.addAttribute("funcao", funcao);
        model.addAttribute("resultados", nacionalidadeDAO.consultarEquipesEFuncionarios(tipoEquipe, funcao));
        return "consultaReq1b";
    }

    // Rota do Req 2 -> abre consultaReq2b.html.
    @GetMapping("/req2-membros-equipe")
    public String req2MembrosEquipe(Model model) {
        model.addAttribute("resultados", nacionalidadeDAO.contarMembrosPorEquipe());
        return "consultaReq2b";
    }

    // Rota do Req 4 -> abre consultaReq4.html
    @GetMapping("/req4-estudios-area")
    public String req4EstudiosArea(Model model) {
        model.addAttribute("resultados", filmeDAO.consultarEstudiosAcimaDaMedia());
        return "consultaReq4";
    }
}