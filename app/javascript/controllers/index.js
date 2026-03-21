// importmap의 controllers/**/*_controller를 Stimulus에 일괄 등록
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)
