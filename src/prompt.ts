export interface PromptTemplate {
  name: string;
  system: string;
  userTemplate: string;
}

export function buildPrompt(template: PromptTemplate, context: string): string {
  return `${template.system}\n\n${template.userTemplate.replace('{{CONTEXT}}', context)}`;
}
