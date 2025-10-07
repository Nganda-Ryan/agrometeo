public class Lab {    
    public static Boolean call (){
        CustomerwsMdsDmCom.CustomerWSPort method = new CustomerwsMdsDmCom.CustomerWSPort();
        CustomerwsMdsDmCom.invioSimpleInfo invio = new CustomerwsMdsDmCom.invioSimpleInfo();
        CustomerwsMdsDmCom.authInfo auth = new CustomerwsMdsDmCom.authInfo();
        
        try{
            auth.contratto = '888012286536';
            auth.password = 'reg-bas2013';
            auth.ser = 'RAS';
            auth.username = '3357466784';
            
            invio.contattiLiberi = new List<String>{'a', 'b', 'c'};
            invio.dataInvio = DateTime.now();
            invio.idInvio = 123456;
            invio.idLista = 654321;
            invio.invioOver = 753951;
            invio.invioStato = 753951;
            invio.nome = 'nome';
            invio.notificaConsegna = 753951;
            invio.notificaInvio = 753951;
            invio.retry = 753951;
            invio.sr = 753951;
            invio.testo = 'testo';  
            invio.tipo = 753951;
            invio.trid = 'trid';
            
            CustomerwsMdsDmCom.serviceResponse response = method.addNewIstantInvio(auth, invio);
            System.debug('response idx :: ' + response.idx);
            System.debug('response statusCode :: ' + response.statusCode);
            System.debug('response statusMessage :: ' + response.statusMessage);

        }catch(Exception e){
            System.debug('ERROR :: ' + e);
        }
                
        return true;
    }
}