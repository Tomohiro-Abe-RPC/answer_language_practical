$(function(){
  $('#submit').on('click',function(){
    submitButton()
  })
});

function submitButton(){
  let textForm1 = Number($('#text_form_1').val())
  let textForm2 = Number($('#text_form_2').val())
  let calcType = $('input[name="radio_calc_type"]:checked').val()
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
  $('#answer').text(calcResult)
}