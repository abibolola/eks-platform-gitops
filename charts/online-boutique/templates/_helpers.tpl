{{- define "online-boutique.labels" -}}
app.kubernetes.io/name: {{ .svcName }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/part-of: online-boutique
app: {{ .svcName }}
{{- end -}}

{{- define "online-boutique.selectorLabels" -}}
app: {{ .svcName }}
{{- end -}}

{{- define "online-boutique.image" -}}
{{- if .svc.digest -}}
{{ .svc.image }}@{{ .svc.digest }}
{{- else -}}
{{ .svc.image }}:{{ .svc.tag | default .root.Values.global.defaultTag }}
{{- end -}}
{{- end -}}