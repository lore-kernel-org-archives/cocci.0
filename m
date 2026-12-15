Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B5606A31D
	for <cocci@archiver.kernel.org>; Tue, 15 Dec 2026 09:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=phC2Z3UX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:date:message-id:mime-version:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
  b=phC2Z3UXLFOoZffITTJaEY/qnoeoqZLVdRaLeqBCic53HwT0XmchZeDD
   i6oT1+wVMoE1xgRvSTiR4GaLIjW68hYoiPW/hmDO5Lhfvsar4PmLzpI2+
   DJPQldC0JsU2a5wS5fZF/UMWbjHt95Q0OWxsj3yfaSuJvUSaC4X0cgd3N
   M=;
X-CSE-ConnectionGUID: x4Z8sLMJRpSd5sA+qc/qKA==
X-CSE-MsgGUID: Q3jUEyaISSKxcm0LLdVg+w==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=cocci-owner@inria.fr; spf=None smtp.helo=postmaster@prod-sympa-app.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  cocci-owner@inria.fr designates 128.93.162.27 as permitted
  sender) identity=mailfrom; client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="cocci-owner@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@prod-sympa-app.inria.fr) identity=helo;
  client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="postmaster@prod-sympa-app.inria.fr";
  x-conformance=spf_only
X-IronPort-AV: E=Sophos;i="6.29,103,1794870000"; 
   d="scan'208";a="310544127"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 15 Dec 2026 10:09:09 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 4CCF48191D; Tue, 15 Dec 2026 10:09:09 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 54442815A3
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 08:16:58 +0100 (CET)
X-CSE-ConnectionGUID: fgVnoSZaQkSD2xRJKcM4/w==
X-CSE-MsgGUID: ZWH/Z4xnQG2QiF8TD0EW3w==
IronPort-SDR: 6b20e96a_Usjgro2GRXOTCx8ny2YfXEaM5FKn/mrXRpYIsUF3+Rd7JQr
 j3Dr3lMV34z9ZmOSJWblkPMdyilzoyc9eO8/FCw==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0G7AQDC6CBrhbaaTQ1aDhABAQsSDIIFC4JBgWwzBwhJj?=
 =?us-ascii?q?VSIehaSOItegT89Ag8BAwFbAQIEAQEBAgSEfo4nAh8GAQQwCQ4BAgQDAgMBA?=
 =?us-ascii?q?QEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQEBAUBJhk8NjBOBLFENS?=
 =?us-ascii?q?AEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBARECDV4BIRUhAQ0BAS4JAYE9EoMCg?=
 =?us-ascii?q?iMHSwYCqWEBh1YBAQKMR4EBggwBAQbcNYFpAgkUAYE4jWlcGoMcaYEhFQEFg?=
 =?us-ascii?q?QaBB4EVNYM1hFiGMYMymkpIgR4DWSwBVRMNCgsHBYE1MwMgCgsSEhgVAhQdE?=
 =?us-ascii?q?g8EFjIdcAwnEikPCIEHGwYFgRxzK4ESgQNbgSsmXQEhgQaBdQKCUIIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHBsXDgIoBhUhC4EJGgUHbQcXJwcYDUgRLDcGDxlCbgeVSIMeA?=
 =?us-ascii?q?QGBDXIrHxCkYIIhoRGELaFhGjMaqlmZCCOkBjeEOYIaOoFcMxMPGxWDIlADG?=
 =?us-ascii?q?Q+OIhmDaY80vlokNT0CBwIHDgMLhUQBAYxWgU4BAQ?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
 Z86q6VhLoxWNrEuVXMVhu8U
IronPort-HdrOrdr: A9a23:tQ7gBqzfE9GyqUmKonngKrPwKL1zdoMgy1knxilNoNJuHPBw8P
 re+Mjyt3fP4gr5PUtMpTnuAsm9qB/nmaKdgrNhWItKPjOW21dARbsKheDfKlbbehEWmNQz6U
 4ZSdkdNDTpNykdsS/l2njeL+od
X-Talos-CUID: 9a23:qNOY7mHbE3VXos8vqmJp+3ASHfsXe0Te91uKM3WaKm1MFPqKHAo=
X-Talos-MUID: 9a23:cwvYuARTpy6N3FhVRXTeuxElBpt45Z2BUnkMv8U6l5GpCndvbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,102,1794870000"; 
   d="scan'208";a="310517013"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDH+kw5cHGFrWNXE7aahuEQUkJy3C4FZhnTE81?=
 =?us-ascii?q?WqQHcte7dPozoE/i5DPd1aqG9dqnn8YF277P6NlnsAeHeV1FTi6CjPWG?=
 =?us-ascii?q?BXJSZN4lyWelrsQu2Lg6KP7pN3hlZMGx8Rqh1z9PkZwogh3j3rqjnSrB?=
 =?us-ascii?q?wzKkZzCs+Sh0R5GV9QHGaPsA=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail2-smtp-roc.national.inria.fr with ESMTP; 15 Dec 2026 08:16:57 +0100
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 02F1820B716B;
	Mon, 14 Dec 2026 23:16:49 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 02F1820B716B
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infraded.org
Date: Mon, 14 Dec 2026 23:16:48 -0800
Message-ID: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: victor.gambier@inria.fr
Subject: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3843
Precedence: list
Precedence: bulk
Sender: cocci-request@inria.fr
X-no-archive: yes
List-Id: <cocci.inria.fr>
List-Help: <https://sympa.inria.fr/sympa/help>, <mailto:sympa_inria@inria.fr?subject=HELP>
List-Subscribe: <https://sympa.inria.fr/sympa/subscribe/cocci>, <mailto:sympa_inria@inria.fr?subject=SUB%20cocci>
List-Post: <mailto:cocci@inria.fr>
List-Owner: <mailto:cocci-request@inria.fr>
List-Archive: <https://sympa.inria.fr/sympa/arc/cocci>
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/_dkUNdQdcntBNAOQC_0MKA>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1

CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
/sys/devices/system/cpu/hotplug/states. Several callers pass phase
suffixes that do not match the cpuhp_state phase they register under.

Add a Coccinelle report-mode script to flag mismatches between the
registered enum cpuhp_state and the state name suffix.

There are several cpuhp_setup_state*() callers intentionally use
descriptive names (such as scs:scs_cache or x86/splitlock) without a
:<phase> suffix. Flagging every name that lacks a phase suffix produces
false-positive noise in make coccicheck. So restrict the check to names
that end with a known phase suffix that conflicts with the registered
cpuhp_state.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
Changes in v2:
1. Expanded the function names instead of using regexp. With this
change, the script completes in ~14 seconds while v1 took ~13 minutes in
my setup.
2. Suffix ":offline" is also accepted when teardown callback is
available and startup is not available.

 scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci

diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
new file mode 100644
index 000000000000..82d6d4c614d7
--- /dev/null
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Check that CPU hotplug state names match their cpuhp_state phase.
+//
+// Confidence: Medium
+// Options: --no-includes
+
+virtual report
+
+@r@
+expression state, label, invoke, startup, teardown, multi;
+position p;
+@@
+(
+  cpuhp_setup_state@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_multi@p(state, label, startup, teardown)
+|
+  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
+|
+  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
+)
+
+@script:python depends on report@
+state << r.state;
+label << r.label;
+startup << r.startup;
+teardown << r.teardown;
+p << r.p;
+@@
+PHASE_SUFFIXES = (
+    ":prepare",
+    ":dead",
+    ":starting",
+    ":dying",
+    ":online",
+    ":offline",
+    ":predown",
+)
+
+s = state.strip()
+n = label.strip()
+if n.startswith('"') and n.endswith('"'):
+    n = n[1:-1]
+    expected = None
+    if s.endswith(("_PREPARE", "_PREP")):
+        expected = (":prepare",)
+    elif s == "CPUHP_BP_PREPARE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":dead",)
+        elif su != "NULL":
+            expected = (":prepare",)
+        else:
+            expected = (":prepare", ":dead")
+    elif s.endswith("_DEAD"):
+        expected = (":dead",)
+    elif s.endswith("_STARTING"):
+        expected = (":starting",)
+    elif s.endswith("_DYING"):
+        expected = (":dying",)
+    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":offline", ":online")
+        else:
+            expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
-- 
2.49.0

