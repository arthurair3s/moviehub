import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['menu']

  connect() {
    this.hideMenu = this.hideMenu.bind(this)
  }

  toggle() {
    this.menuTarget.classList.toggle('hidden')
  }

  hideMenu(event) {
    if (!this.element.contains(event.target)) {
      this.menuTarget.classList.add('hidden')
    }
  }
}
