import Foundation

print("Aula 1 de Swift!!")
// Níveis de experiência do aluno
enum NivelExperiencia: String {
    case iniciante = "Iniciante"
    case intermediario = "Intermediário"
    case avancado = "Avançado"
}

// Categorias de aulas
enum CategoriaAula: String {
    case musculacao = "Musculação"
    case spinning = "Spinning"
    case yoga = "Yoga"
    case funcional = "Funcional"
    case luta = "Luta"
}

struct PlanoAssinatura {
    let nome: String
    let valorMensalidade: Double
    let possuiPersonal: Bool
    let limiteAulasColetivas: Int
    let duracaoMeses: Int
}

// Catálogo em memória (Simulação de Banco de Dados)
struct CatalogoPlanos {
    static let mensal = PlanoAssinatura(nome: "Mensal", valorMensalidade: 150.0, possuiPersonal: false, limiteAulasColetivas: 4, duracaoMeses: 1)
    static let trimestral = PlanoAssinatura(nome: "Trimestral", valorMensalidade: 130.0, possuiPersonal: false, limiteAulasColetivas: 12, duracaoMeses: 3)
    static let anual = PlanoAssinatura(nome: "Anual", valorMensalidade: 100.0, possuiPersonal: true, limiteAulasColetivas: 99, duracaoMeses: 12)
    
    static let todos: [PlanoAssinatura] = [mensal, trimestral, anual]
}

// Entidade Genérica (Base)
class Pessoa {
    var nome: String
    var email: String
    var funcao: String
    
    init(nome: String, email: String, funcao: String) {
        self.nome = nome
        self.email = email
        self.funcao = funcao
    }
}

// Subclasse para Alunos
class Aluno: Pessoa {
    let matricula: String
    var plano: PlanoAssinatura
    var nivel: NivelExperiencia
    
    init(nome: String, email: String, matricula: String, plano: PlanoAssinatura, nivel: NivelExperiencia) {
        self.matricula = matricula
        self.plano = plano
        self.nivel = nivel
        super.init(nome: nome, email: email, funcao: "Aluno")
    }
    
    // Métodos para atualização dinâmica conforme pedido
    func atualizarPlano(novoPlano: PlanoAssinatura) {
        self.plano = novoPlano
    }
    
    func atualizarNivel(novoNivel: NivelExperiencia) {
        self.nivel = novoNivel
    }
}

// Subclasse para Instrutores
class Instrutor: Pessoa {
    var especialidade: CategoriaAula
    
    init(nome: String, email: String, especialidade: CategoriaAula) {
        self.especialidade = especialidade
        super.init(nome: nome, email: email, funcao: "Instrutor")
    }
}