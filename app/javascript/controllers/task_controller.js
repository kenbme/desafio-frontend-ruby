import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "title",
    "completed",
    "externalUserName",
    "externalCompany",
    "externalCity"
  ]

  syncUser() {
    fetch("/desafio/sync_user", {
      method: "POST",
      headers: {
        "X-CSRF-Token": document
          .querySelector("meta[name='csrf-token']")
          .content,
        "Accept": "application/json"
      }
    })
      .then(response => response.json())
      .then(task => {
        this.titleTarget.textContent = task.title
        this.completedTarget.textContent = task.completed
        this.externalUserNameTarget.textContent = task.external_user_name
        this.externalCompanyTarget.textContent = task.external_company
        this.externalCityTarget.textContent = task.external_city
      })
      .catch(error => {
        console.error("Erro ao sincronizar usuário:", error)
      })
  }
}
