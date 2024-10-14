import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="clipboard"
export default class extends Controller {
  static targets = [ "source", "copy" ]

  copy(){
    // ボタンクリック時、クリップボードにコピーする
    navigator.clipboard.writeText(this.sourceTarget.textContent.trim())
  }
}
