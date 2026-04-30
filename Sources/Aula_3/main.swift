import Foundation

print("Aula 3 de Swift!!")

// MARK: - Contrato de Comportamento
protocol ContratoManutencao {
    // Propriedades apenas de leitura { get }
    var nomeItem: String { get }
    var historico: [String] { get }
    
    // Ações exigidas pelo contrato
    func realizarReparo(data: String) -> Bool
    func statusRegularidade() -> Bool
}

// MARK: - Entidade Física
class EquipamentoFisico: ContratoManutencao {
    let nomeItem: String
    private(set) var historico: [String] = []
    
    // Estado de funcionamento da máquina
    var estaFuncionando: Bool 
    
    init(nome: String, funcionando: Bool = true) {
        self.nomeItem = nome
        self.estaFuncionando = funcionando
    }
    
    // Implementação obrigatória do protocolo
    func realizarReparo(data: String) -> Bool {
        // Regra: se defeituoso, a manutenção falha obrigatoriamente
        if !estaFuncionando {
            print("❌ Falha na manutenção: O equipamento '\(nomeItem)' encontra-se defeituoso de forma irreversível.")
            return false
        }
        
        historico.append("Manutenção executada em: \(data)")
        print("✅ Manutenção registrada para o equipamento '\(nomeItem)'.")
        return true
    }
    
    func statusRegularidade() -> Bool {
        // Consideramos regular se a máquina funciona e tem um histórico de manutenção
        return estaFuncionando && !historico.isEmpty
    }
}

// MARK: - Contrato Base de Aulas
protocol Aula {
    var nome: String { get }
    var instrutor: Instrutor { get }
    var categoria: CategoriaAula { get }
    var descricao: String { get }
}

// MARK: - Entidades Independentes

class TurmaColetiva: Aula {
    let nome: String
    let instrutor: Instrutor
    let categoria: CategoriaAula
    let descricao: String
    
    let capacidadeMinima: Int
    let capacidadeMaxima: Int
    
    // Array encapsulado para proteger os dados das inscrições
    private(set) var alunosInscritos: [Aluno] = []
    
    init(nome: String, instrutor: Instrutor, categoria: CategoriaAula, descricao: String, capMinima: Int, capMaxima: Int) {
        self.nome = nome
        self.instrutor = instrutor
        self.categoria = categoria
        self.descricao = descricao
        self.capacidadeMinima = capMinima
        self.capacidadeMaxima = capMaxima
    }
    
    // Lógica de negócio para inscrição
    func inscrever(aluno: Aluno) -> Bool {
        // Regra 1: Verificar se há vagas
        if alunosInscritos.count >= capacidadeMaxima {
            print("🚫 Inscrição negada: A turma '\(nome)' atingiu a capacidade máxima de \(capacidadeMaxima) alunos.")
            return false
        }
        
        // Regra 2: Verificar se o aluno já está inscrito (compara pela matrícula única)
        if alunosInscritos.contains(where: { $0.matricula == aluno.matricula }) {
            print("⚠️ Inscrição negada: O aluno \(aluno.nome) já está matriculado nesta turma.")
            return false
        }
        
        // Se passar pelas regras, efetiva a inscrição
        alunosInscritos.append(aluno)
        print("✅ Aluno \(aluno.nome) inscrito com sucesso na turma '\(nome)'. Vagas restantes: \(capacidadeMaxima - alunosInscritos.count)")
        return true
    }
}

class TreinoPersonal: Aula {
    let nome: String
    let instrutor: Instrutor
    let categoria: CategoriaAula
    let descricao: String
    
    // Para um treino de personal, opcionalmente alocamos apenas 1 aluno por vez
    var alunoAtual: Aluno?
    
    init(nome: String, instrutor: Instrutor, categoria: CategoriaAula, descricao: String) {
        self.nome = nome
        self.instrutor = instrutor
        self.categoria = categoria
        self.descricao = descricao
    }
    
    func agendar(para aluno: Aluno) {
        self.alunoAtual = aluno
        print("✅ Treino de personal '\(nome)' agendado para \(aluno.nome) com o instrutor \(instrutor.nome).")
    }
}

// ==========================================
// MARK: - TESTES DO DIA 2
// ==========================================

print("\n--- TESTANDO EQUIPAMENTOS E MANUTENÇÃO ---")
let esteira = EquipamentoFisico(nome: "Esteira Ergométrica", funcionando: true)
esteira.realizarReparo(data: "20/10/2023") // Vai dar certo

let bicicletaQuebrada = EquipamentoFisico(nome: "Bicicleta Spinning", funcionando: false)
bicicletaQuebrada.realizarReparo(data: "21/10/2023") // Vai falhar pela regra de negócio


print("\n--- TESTANDO ARQUITETURA DE AULAS ---")
// Usando as instâncias do Dia 1 (Garanta que os alunos e instrutor já estejam criados no seu main)
let instrutorYoga = Instrutor(nome: "Dhalsim", email: "dhalsim@yoga.com", especialidade: .yoga)
let alunoTeste1 = Aluno(nome: "Ryu", email: "ryu@email.com", matricula: "A01", plano: CatalogoPlanos.mensal, nivel: .avancado)
let alunoTeste2 = Aluno(nome: "Ken", email: "ken@email.com", matricula: "A02", plano: CatalogoPlanos.mensal, nivel: .intermediario)

let turmaYoga = TurmaColetiva(
    nome: "Yoga Matinal",
    instrutor: instrutorYoga,
    categoria: .yoga,
    descricao: "Aula de alongamento e foco.",
    capMinima: 1,
    capMaxima: 2 // Capacidade bem baixa para testar o limite
)

// Tentativas de inscrição
turmaYoga.inscrever(aluno: alunoTeste1) // 1ª vaga OK
turmaYoga.inscrever(aluno: alunoTeste1) // Repetido (Vai negar)
turmaYoga.inscrever(aluno: alunoTeste2) // 2ª vaga OK
turmaYoga.inscrever(aluno: aluno1)      // Sem vagas (Vai negar - usando aluno1 do Dia 1 se você o manteve)