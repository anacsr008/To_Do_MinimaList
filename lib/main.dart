import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title:'To Do MinimaList',

      //identidade visual
      theme:ThemeData(
        useMaterial3: true,

        //esquema de cores
        colorScheme: ColorScheme.fromSeed(
          seedColor: _TarefaScreen.rosaescuro,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
           centerTitle: false, 
           elevation: 0,      // Sem sombra/elevação
           backgroundColor: _TarefaScreen.rosaescuro , 
           foregroundColor: _TarefaScreen.branco, 

        titleTextStyle: TextStyle(
           fontFamily: 'Helvetica',   // Família Helvetica
           fontSize: 22,              // Tamanho 22
           fontWeight: FontWeight.bold, // Negrito
           color: _TarefaScreen.branco,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder( 
            borderRadius: BorderRadius.circular(12),//raio da borda circular de tamanho 12
          ),
          
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),//EdgeInsets.simetrica(horizontal tamanho 16 e vertical tamanho 6)
        ),
      ),

      home: const TarefaScreen(),

      );
  }
}

//POO - Programação orientada a objetos
class Tarefa {
  final String id;
  String titulo;
  bool concluida;

 Tarefa({
    required this.id, 
    required this.titulo,
    this.concluida = false
    });

}//Tarefa

class TarefaScreen extends StatefulWidget{
  const TarefaScreen({super.key});
  @override
  State<TarefaScreen> createState() => _TarefaScreen();
}

class _TarefaScreen extends State<TarefaScreen> {
  static const Color branco = Color.fromARGB(255, 255, 255, 255);
  static const Color corCard = Color.fromARGB(255, 255, 221, 233);
  static const Color rosaclaro = Color.fromARGB(255, 255, 115, 166);
  static const Color rosaescuro = Color.fromARGB(255, 255, 105, 180);
  static const Color corTexto = Color.fromARGB(255, 45, 45, 45);


  final List<Tarefa> _tarefas = [
    Tarefa( id:'1', titulo: 'Comprar pão, leite e ovo'),
    Tarefa( id:'2', titulo: 'Responder e-mails do trabalho', concluida: true),
    Tarefa( id:'3', titulo: 'Academia às 18h'),
  ];

  final TextEditingController _controller = TextEditingController();


  
  //um painel que aparece em cima da tela principal
  void _abrirBottomSheet(){
    showModalBottomSheet( 
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context){
        return Padding( 
          padding: EdgeInsets.only( 
            left: 24,
            right: 24, 
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ), 
          child: Column(  
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container (   
                  width: 40,
                  height: 4,
                  margin: EdgeInsets.only( bottom: 20 ),
                  decoration: BoxDecoration(  
                    color: corTexto,
                    borderRadius: BorderRadiusDirectional.circular(2)
                  ),
                ),
               ),
              Text(  
                'Nova Tarefa',
                style:TextStyle(    
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: corTexto,
                ),
              ),
              SizedBox(height: 16,),
              TextField(   
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(   
                  hintText: 'O que precisa ser feito?',
                  filled: true,
                  fillColor: branco,
                  border: OutlineInputBorder(  
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder( 
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide( 
                      color: rosaescuro,
                      width: 2,
                    ),
                  ),
                ),
                onSubmitted: (_) => _adicionarTarefa(),
              ),
              SizedBox(height: 16,),
              ElevatedButton(  
                onPressed: _adicionarTarefa,
                style: ElevatedButton.styleFrom ( 
                  backgroundColor:rosaescuro,
                  foregroundColor: branco,
                  padding: EdgeInsets.symmetric( vertical: 16),
                  shape:RoundedRectangleBorder( 
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text (  
                  'Adicionar',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                  ),
                ),
            ]
          ),
        );
      }
    );
  }

  void _adicionarTarefa(){
    final texto = _controller.text.trim();
    if(texto.isEmpty) return;

    setState( () {
      _tarefas.add(Tarefa(  
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        titulo: texto,
      ));
    });

    _controller.clear();
    Navigator.pop(context);
  }

  void _alternarStatus(String id){
    setState((){
      final tarefa = _tarefas.firstWhere((t) => t.id ==id);
      tarefa.concluida = !tarefa.concluida;
    });
  }

  void _deletarTarefa(String id) {
    final index = _tarefas.indexWhere((t) => t.id == id );
    final tarefaRemovida = _tarefas[index];

    setState (() => _tarefas.removeAt(index));

  }

  //Toda classe que tenha um stateless ou stateful widget
  //precisa ter um widget build(BuildContext context)
  //A estrutura visivel da nossa página

  @override
  Widget build(BuildContext context){
    return Scaffold(
      //Por aqui podemos definir algumas caracteristicas, como:
      //cor de fundo do app, tamanho da fonte, cor das letra,
      backgroundColor: branco,

      //Quase todos os elementos
      //AppBar - Funciona como um header
      appBar: AppBar(
        title: Text('2DO MinimaList'),
        actions: [
          Padding(
            padding: const EdgeInsets.only (right: 16),
            child: Center(
              child: Text(
                '${_tarefas.where ((t) => !t.concluida).length} pendentes',
                style: const TextStyle(
                  color: corCard,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),

      //body
      //ListView - visualização na tela em formato de lista, como o WhatsApp

      body: ListView.builder(
        //atributos
        padding: const EdgeInsets. only (top: 12, bottom: 80),  
        itemCount: _tarefas.length,  //Contagem de itens com o tamanho da_tarefas
        itemBuilder:(context, index){
          final tarefa = _tarefas[index];
          //Aqui se encontra o método para gestificar e o celular entender as coisas
          return Dismissible(   

            key: UniqueKey(),
            direction: DismissDirection.endToStart,
            
            onDismissed: (_) => _deletarTarefa(tarefa.id),
            child:Card(  
              child: GestureDetector ( 
                
            child: ListTile(  
              contentPadding: const EdgeInsets.symmetric( 
                horizontal: 16, vertical: 8,
              ),
              leading: Checkbox(  
                value: tarefa.concluida,
                activeColor: rosaescuro,
                shape: RoundedRectangleBorder(  
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (_) => _alternarStatus(tarefa.id),
                ),

                 title: Text( 
                 tarefa.titulo,
                 style: TextStyle( 
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  decoration: tarefa.concluida ? TextDecoration.lineThrough : TextDecoration.none,
                  color: tarefa.concluida ? rosaescuro : corTexto,
                 ),
              ),

              subtitle: Text(  
                tarefa.concluida ? 'Concluída' : 'Pendente',
                style: TextStyle( 
                  fontSize: 12,
                  color: tarefa.concluida ? const Color.fromARGB(181, 251, 47, 149) : rosaclaro,
                ),
              ),
            ),
          ),
        ),
        );

        },
      ),
      floatingActionButton: FloatingActionButton.extended (
        onPressed:_abrirBottomSheet,
        backgroundColor: rosaescuro,
        foregroundColor: branco,
        icon: const Icon(Icons.add),
        label: const Text('Nova Tarefa'),
      ),
    );
 }
}
