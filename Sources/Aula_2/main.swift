import Foundation

print("Aula 2 de Swift!!")

// Nível de experiência do aluno
enum NivelExperiencia: String {
    case iniciante = "Iniciante"
    case intermediario = "Intermediário"
    case avancado = "Avançado"
}

// Categorias de aulas oferecidas
enum CategoriaAula: String {
    case musculacao = "Musculação"
    case spinning = "Spinning"
    case yoga = "Yoga"
    case funcional = "Funcional"
    case luta = "Luta"
}

// Entidade de Negócio: Plano
struct PlanoAssinatura {
    let nome: String
    let valorMensalidade: Double
    let incluiPersonalTrainer: Bool
    let limiteAulasColetivas: Int
    let duracaoMeses: Int
}

// Catálogo em Memória (Simulando Banco de Dados)
struct CatalogoPlanos {
    static let mensal = PlanoAssinatura(
        nome: "Mensal", 
        valorMensalidade: 150.0, 
        incluiPersonalTrainer: false, 
        limiteAulasColetivas: 5, 
        duracaoMeses: 1
    )
    
    static let trimestral = PlanoAssinatura(
        nome: "Trimestral", 
        valorMensalidade: 120.0, 
        incluiPersonalTrainer: false, 
        limiteAulasColetivas: 15, 
        duracaoMeses: 3
    )
    
    static let anual = PlanoAssinatura(
        nome: "Anual", 
        valorMensalidade: 99.90, 
        incluiPersonalTrainer: true, 
        limiteAulasColetivas: 999, // Representando ilimitado
        duracaoMeses: 12
    )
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

// Entidade Derivada: Aluno
class Aluno: Pessoa {
    // A matrícula é uma constante (let) pois não deve mudar
    let matricula: String
    
    // Plano e nível são variáveis (var) pois podem ser atualizados dinamicamente
    var plano: PlanoAssinatura
    var nivel: NivelExperiencia
    
    init(nome: String, email: String, matricula: String, plano: PlanoAssinatura, nivel: NivelExperiencia) {
        self.matricula = matricula
        self.plano = plano
        self.nivel = nivel
        // Chamada ao inicializador da classe pai (Pessoa)
        super.init(nome: nome, email: email, funcao: "Aluno")
    }
    
    // MARK: - Métodos de Atualização Dinâmica
    
    func atualizarPlano(para novoPlano: PlanoAssinatura) {
        self.plano = novoPlano
    }
    
    func atualizarNivel(para novoNivel: NivelExperiencia) {
        self.nivel = novoNivel
    }
}

// Entidade Derivada: Instrutor
class Instrutor: Pessoa {
    var especialidade: CategoriaAula
    
    init(nome: String, email: String, especialidade: CategoriaAula) {
        self.especialidade = especialidade
        // Chamada ao inicializador da classe pai (Pessoa)
        super.init(nome: nome, email: email, funcao: "Instrutor")
    }
}