# DVO-L4-3C8B52
# Спільні іменовані шаблони для імен ресурсів і набору labels

{{/*
Формування повного імені ресурсу на основі імені Helm-релізу та імені чарта.
*/}}
{{- define "devopslab1.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Спільні labels для Kubernetes-об'єктів.
*/}}
{{- define "devopslab1.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
mascot: harbuz
{{- end }}