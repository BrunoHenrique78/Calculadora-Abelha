<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>

<h1>Calculadora sobre média de Abelhas Europeias (<i>Apis mellifera</i>) em caixas modelo Langstroth no Brasil 🐝🗃️:</h1>
    
        <br>
    
    <h2>Informe a quantidade de caixa(s) de abelha(s): <input type="number" id="ipt_caixa"><span>.</span></h2>
    
        <br>
    
    <h2>Informe o número de quadro(s) por caixa: <input type="number" id="ipt_num_quadro"><span>.</span></h2>

        <br>

    <h2>Produção por colmeia: <input type="number" id="ipt_producaocolmeia"><span>KG.</span></h2>
    
        <br>

    <h2>Preço KG do mel: <input type="number" id="ipt_preco"><span>KG.</span></h2>

        <br>
    
    <h2>Número de colmeias: <input type="text" id="ipt_ncolmeia"><span>.</span></h2>

        <br>

    <h2>Quantidade de colmeias perdidas: <input type="number" id="ipt_perda"><span>.</span></h2>

        <button onclick="calcular()">Calcular abelha(s)</button>

<div id="div_alert"></div>

</body>
</html>
<script>

function calcular(){

let caixa = Number (ipt_caixa.value);
let quadro = Number (ipt_num_quadro.value);

    let troca_caixa = 325; // Valor em média do valor da caixa.
    let caixa_enxame = (troca_caixa + 465); // Valor médio da caixa junto com o enxame de abelha, e em média uma colmeia com as abelhas (enxame) custa 465.
    let mel = 1000; // Valor médio que o apicultor de mel por perde de caixa descartada.

        let frq_ref = 200; // Valor imaginário pois ainda não temos os dados do sensor.
                          // frq_ref = frequência de referência.
                             // 180 = valor para colmeia fraca. (72%)
                            // 250= valor para colmeia normal. (100%)
                           // 320= valor para colmeia forte. (128%)
                          // 240 = teste para mostrar até onde vai a estimativa da população. (96%)
                         // 210 = teste para mostrar até onde vai a estimativa da população. (84%)
                        // 220 = teste para mostrar até onde vai a estimativa da população. (88%)
                       // 200 = teste para mostrar até onde vai a estimativa da população. (80%)

let ncolmeia = Number(ipt_ncolmeia.value);
let producaocolmeia = Number(ipt_producaocolmeia.value);
let perda = Number(ipt_perda.value);
let preco = Number(ipt_preco.value);

    let prodtotal = ncolmeia * producaocolmeia; // Calculo para descobrir o quanto o produtor iria conseguir em KG de mel sem nenhuma perda.
    let receita = prodtotal * preco; // Calculo para descobrir o valor total que o produtor iria conseguir em relação á produção de mel sem nenhuma perda.
    let perdamel = producaocolmeia * perda; // Calcula a perda em KG de mel. 
    let perdatotal = perdamel * preco; // Calcula a perda em reais e relação aos KG perdidos de mel.
    let prejuizo = receita - perdatotal; // Calcula o quanto o produtor ganhou com a sua produção junto com a perda.

div_alert.innerHTML = "";

    let pop_max = ((quadro * 9000) * caixa); // 9000 porque é a quantidade máxima de Abelhas Europeias que um quadro pode atingir.
                                            // pop_max = população máxima.
    
    let pop_max_total = (pop_max / caixa); // Para encontrar a quantidade máxima que aquela colmeia deve atingir em média.

    let pop_min = ((quadro * 7000) * caixa); // É a quantidade mínima de Abelhas Europeias que um quadro pode atingir.
        
    let pop_min_total = (pop_min / caixa); // Para encontrar a quantidade mínima que aquela colmeia deve atingir em média.

        let ind_ocp_virgu = (frq_ref / 250); // 250 porque é a média de frequência que as Abelhas Europeias produzem.
                                          // ind_ocp_virgu = índice de ocupação (vírgula).
        
        let ind_ocp_int = (((frq_ref / 250) * 100)); // ind_ocp_porc = índice de ocupação
    
        let pop_media = ((((pop_max + pop_min) / 2) * ind_ocp_virgu)); // achar o valor médio de abelhas dentro das caixas, contando com todas as caixas.
                                                                    // pop_media = população média.
        
        let pop_media_esp = (((pop_media / caixa) * ind_ocp_virgu)); // achar o valor médio de abelhas dentro de cada caixa.
                                                                  // pop_media_esp = população média específica.
        
            if (caixa > 1){
                
                div_alert.innerHTML += `<br><h3>A população máxima que pode ter na quantidade de ${caixa} caixas Langstroth é de ${pop_max}.</br></h3>
                                        <br><h3>Ou seja, a quantidade máxima de cada colmeia gira em torno de: ${pop_max_total}.</br></h3>
                                        <br><h3>Já a quantidade mínima contando todas as caixas é de ${pop_min}.</br></h3>
                                        <br><h3>E a quantidade mínima de abelhas em cada caixa em média deve ser de: ${pop_min_total}.</br></h3>   
                                       `;
            
            if (ind_ocp_int > 100){
                
                div_alert.innerHTML += `<br><h3>E o índice de ocupação é de: ${ind_ocp_int}%.</br></h3>
                                       `;
            }
            else if (ind_ocp_int < 80){
                
                div_alert.innerHTML += `<br><h3>E o índice de ocupação é de: ${ind_ocp_int}%.</br></h3>
                                       `;
            }
            else{
                div_alert.innerHTML += `<br><h3>E o índice de ocupação é de: ${ind_ocp_int}%.</br></h3>
                                       `;
            };
            }
           else if(caixa == 1){
                
                div_alert.innerHTML += `<br><h3>A população máxima na quantidade de ${caixa} caixa Langstroth é de: ${pop_max_total}.</br><h3>
                                        <br><h3>Já a quantidade mínima é de: ${pop_min_total}.</br><h3>
                                        <br><h3>E o índice de ocupação é de: ${ind_ocp_int}%.</br></h3>
                                       `;
           };
           if(pop_media < pop_min){

                div_alert.innerHTML += `<br><h2 style="color: blue;">🚨 ALERTA, a média da população de abelhas sobre todas as caixas está em torno de ${pop_media.toFixed(0)} que é abaixo do esperado.</br></h2>
                                       `;

                if(pop_media_esp < pop_min_total){
                    
                    div_alert.innerHTML += `<br><h2 style="color: blue;">🚨 ALERTA, a média da população de abelhas em uma caixa está em torno de ${pop_media_esp.toFixed(0)} que é abaixo do esperado.</br></h2>
                                            <br><h3>A perda de mel é ${perdamel} KG.</br></h3>
                                            <br><h3>A receita é de R$ ${receita}.</br></h3>
                                            <br><h3>A perda total é de R$ ${perdatotal}.</br></h3>
                                            <br><h3>O prejuízo é de R$ ${prejuizo}.</br></h3>
                                           `;
                };
                                      
           };
           if(pop_media > pop_max){

                div_alert.innerHTML += `<br><h2 style="color: red;">🚨 ALERTA, a média da população de abelhas sobre todas as caixas está em torno de ${pop_media.toFixed(0)} que é acima do esperado.</br></h2>
                                       `;

                if(pop_media_esp > pop_max_total){
                    
                    div_alert.innerHTML += `<br><h2 style="color: red;">🚨 ALERTA, a média da população de abelhas em uma caixa está em torno de ${pop_media_esp.toFixed(0)} que é acima do esperado.</br></h2>
                                            <br><h3>A perda de mel é ${perdamel} KG.</br></h3>
                                            <br><h3>A receita é de R$ ${receita}.</br></h3>
                                            <br><h3>A perda total é de R$ ${perdatotal}.</br></h3>
                                            <br><h3>O prejuízo é de R$ ${prejuizo}.</br></h3>
                                           `;
                };
            };

}
</script>
