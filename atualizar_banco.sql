-- Atualização da tabela public.patients para suportar os novos campos de cobrança, dia/horário fixo e aniversário
ALTER TABLE public.patients
  ADD COLUMN IF NOT EXISTS modalidade_cobranca text,
  ADD COLUMN IF NOT EXISTS valor_sessao numeric,
  ADD COLUMN IF NOT EXISTS dia_fixo text,
  ADD COLUMN IF NOT EXISTS horario_fixo text,
  ADD COLUMN IF NOT EXISTS data_nascimento date;
