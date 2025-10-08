{{/*
Return a full name with release
*/}}
{{- define "myapp.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Return labels for resources
*/}}
{{ define "myapp.labels" }}
app.kubernetes.io/name: {{ include "myapp.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
environment: {{ .Values.environment | default "dev" }}
{{ end }}