import { Controller, Get, Param } from "@nestjs/common";
import { PlansService } from "./plans.service.js";

@Controller("plans")
export class PlansController {
  constructor(private readonly plansService: PlansService) {}

  @Get()
  findAll() {
    return this.plansService.findAll();
  }

  @Get(":code")
  findByCode(@Param("code") code: string) {
    return this.plansService.findByCode(code);
  }
}
