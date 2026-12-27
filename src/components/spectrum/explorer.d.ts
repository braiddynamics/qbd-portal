export function createSpectrum(host: HTMLElement | null): {
  render(): string;
  animate(): () => void;
};
