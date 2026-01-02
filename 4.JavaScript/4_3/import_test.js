// alert('test');

window.onload = function() {
  document.getElementById('submit').addEventListener('click',function(){
    submitButton()
  });
}

function submitButton(){
  let textForm1 = Number(document.getElementById('text_form_1').value)
  let textForm2 = Number(document.getElementById('text_form_2').value)
  let calcType = getCalcType()
  let calcResult = 0
  switch(calcType) {
    case "plus":
      calcResult = textForm1 + textForm2
      break;
    case "minus":
      calcResult = textForm2 - textForm1
      break;
    // 演習問題で書き足す予定のところ ここから
    case "multiple":
      calcResult = textForm1 * textForm2
      break;
    case "devision":
      calcResult = textForm1 / textForm2
      break;
    // 演習問題で書き足す予定のところ ここまで
    default:
      alert('calc type was not selected.')
      return false;
  }
  // 演習問題で書き換える予定のところ
  // alert('結果は'+ calcResult +'です。')
  document.getElementById('answer').textContent = calcResult
}

function getCalcType(){
  let calcType = null
  document.getElementsByName('radio_calc_type').forEach(function(e){
    if(e.checked){
      calcType = e.value
    }
  })
  return calcType
}