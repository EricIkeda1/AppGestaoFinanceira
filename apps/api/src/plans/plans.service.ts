import { Injectable, NotFoundException } from "@nestjs/common";
import { PrismaService } from "../prisma/prisma.service.js";

@Injectable()
export class PlansService {
  constructor(private readonly prisma: PrismaService) {}

  async findAll() {
    const plans = await this.prisma.plan.findMany({
      where: { isActive: true },
      orderBy: { sortOrder: "asc" },
      select: {
        id: true,
        code: true,
        name: true,
        description: true,
        monthlyPrice: true,
        annualPrice: true,
        currency: true,
        features: true,
        limits: true,
      },
    });

    return {
      plans: plans.map((plan) => ({
        ...plan,
        monthlyPrice: Number(plan.monthlyPrice),
        annualPrice: Number(plan.annualPrice),
        features: Array.isArray(plan.features) ? plan.features : [],
      })),
    };
  }

  async findByCode(code: string) {
    const plan = await this.prisma.plan.findFirst({
      where: {
        code: code.toUpperCase(),
        isActive: true,
      },
      select: {
        id: true,
        code: true,
        name: true,
        description: true,
        monthlyPrice: true,
        annualPrice: true,
        currency: true,
        features: true,
        limits: true,
      },
    });

    if (!plan) {
      throw new NotFoundException("Plano não encontrado.");
    }

    return {
      ...plan,
      monthlyPrice: Number(plan.monthlyPrice),
      annualPrice: Number(plan.annualPrice),
      features: Array.isArray(plan.features) ? plan.features : [],
    };
  }
}
