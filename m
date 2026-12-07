Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4F4606A31D
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=iftHDTBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:date:message-id:mime-version:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=vtbT/7oalYEtkZj7M0Xq2pHAobhEegZslCyfHChK97E=;
  b=iftHDTBgsnBvHJQ6nZvXMotFQtkVWhtza+Ei/85Kfn0u6Of5euJy3bwa
   6uJTvzyqIgWyVHE4M5hSFvnFuICFqbRUKrumX2Il9FzJMAvk9X56LE+p6
   RumnBWBkuDGpnc2uw4NU4cBw1ooItUEdJdw1HN3Dh2eeMvHt/3XiKnZBi
   s=;
X-CSE-ConnectionGUID: 9HfgRzbPTKuCSXCO2AVLCg==
X-CSE-MsgGUID: VA95qezdQNypieWHF+bjGQ==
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
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="309219289"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:08 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id F26E381B54; Mon,  7 Dec 2026 10:35:07 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 666B381B1A
	for <cocci@sympa.inria.fr>; Mon,  7 Dec 2026 10:29:19 +0100 (CET)
X-CSE-ConnectionGUID: 47N6RCDvQ8ug5Mx6aHRkZQ==
X-CSE-MsgGUID: WwRWa3QbRLGcP6KkZdIVJQ==
IronPort-SDR: 6b167c6e_NpSlPlP9Or7gjGMxUVtOFbUQffoMHhVRIqdJrnnhUg9rbPE
 waJ7FATrSQfbrccyhcBozX4F56+/P2ucrkv28oA==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0FlAwDqehZrcraaTQ1aDhABAQsSDIIFC4JBgWwzBwhJj?=
 =?us-ascii?q?VSIehaSOYtegT89Ag8BAwFbAQIEAQEBAgSEfo4nAh8GAQQwCQ4BAgQDAgMBA?=
 =?us-ascii?q?QEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAYEMhk8NjBOBLFENSAEBA?=
 =?us-ascii?q?QEBAQEBAQEBAQEBAQEBAQEBAQEBARECDV4BIRUhAQ0BAS4JAYE9EoMCgiMHS?=
 =?us-ascii?q?wYCqAABh1YBAQKMR4EBggwBAQbcNYFpAgkUAYE4jWlcgzVpgSEVAQWBBoEHg?=
 =?us-ascii?q?RU1gzWEWIYxgzKBcpgvSIEeA1ksAVUTDQoLBwWBNTMDIAoLEhIYFQIUHRIPB?=
 =?us-ascii?q?BYyHXAMJxIpDwiBBxsGBYEccyuBEoEDW4ErJl0BIYEGgXYCglGCAAIBRkEOB?=
 =?us-ascii?q?0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFB2YYDUgRLDcGDxlCbgeVGoMfAYENckoQp?=
 =?us-ascii?q?GCCIaERhC2hYBozGqpYAZkII6QFN4Q5gho6gVwzEw8bFYMiUAMZD44ihAKPN?=
 =?us-ascii?q?L8nJDU9AgcCBw4DC4VEAQGMVoFOAQE?=
IronPort-PHdr: A9a23:Pej5rxQ7T/QdjK6YNYd2ZMpwctpsok2WAWYlg6HPa5pwe6iut67vI
 FbYra00ygOSAsODsrkV1buJ++C4ACpcusjH6CpDOLV3FDY7yuwu1zQ6B8CEDUCpZNXLVAcdW
 OlkahpO0kr/D3JoHt3jbUbZuHy44G1aMBz+MQ1oOra9QdaK3Iy42O+o5pLcfRhDiiajbrNuN
 hW2qhjautULjYd4Jas8xBnErmFUd+hLym9lIVOekhL+68yt+JJv7zlct+gu+sNOUKj2Zbg0Q
 aJdAD87L207+crnuAXMQgeI+nYSSHgdnABSAwjC4hH6X5PxvTX/u+FgxiSUPtD4QK4tVzi64
 KllUBDnhD4ZOjA27W/bksN/gr5VrxKnvBx/3pXbYJqJO/pkf6PSZs0VSGxcVctMTSNBA4e8b
 4wSD+odOOtTsofwq0cSoRa4GAKhAv7kxD1ViX/sxaA00/ovHB/b0gIuHNwAt3vbotruOasOU
 u241rXEwC/fY/9K3zr29YjGcgomofGJRb9+a9DRxlM0FwzfiFWQr5bqNC6Q2OQQtmiU9fBgX
 v+xhWU6tg96vz+hzdorh4nRmoIV0VXE+D59wIY0I924VUF6bcShEJtRqy6aLYx2QtglQ2Fmp
 CY20KEJuZm+fCUTzpks2hHQZeCdfYeS/hLjSPieIS1+hH99eL+zmRi8/Ey8xuDyUsS4zUtGo
 jdGn9XStn0AyxPe58mHRPZz40qtxDiC2x3c5O9LL044i6rWJp4vz7MtlZcfrULOFTL1lkXul
 KKaa0sp9vKq5unleLnqu5+ROoBuhg3jMakihMqyCvkiPAcURWiU4+G82aXj/ULnRLVKieU7k
 q3YsJDcOMQaqbS1AwpU0ok/8Ra/CCym0NMWnXkbNl5KZBWHj43xN1HPJvD3E+u/jkyxnDpl3
 fzLPL/sDo/QInXDn7rtZ6tx5k1CxAYryNBQ/ZNUCrUPIPLpXU/xscTVDgclMwyvxubqE9F91
 oIYWWKSDa6VKqbSsV6U6eI1JOmMf4gVuDjhK/Q/+/Huino5lUcHfaa1xZsXdGy4HvN+LkWde
 3XtjM0OEWMOvgclTe3qiViCXiVJZ3moRa485zc7CJinDYjZXIytjqaB0D+hHpJKfmBGFkyME
 XDweoqYXPcDdD6dIs56nzwfVbmhTpch2gu0uA/7zbpnNOvU9TcCuZLtzth5/+vTmgoq+jxuE
 8udy32NT31znm4QWTM6xK9/rlJ6ylmAy6Z1m/JXG8FL6/NTTAg6K53SwfZiBtD2WwLBeMqJS
 Vm8TtWjADE+Usgxw9gVY0Z6FdWikgrP0DatA78Qj7CEGZ808qPZ33XpP8hzxHjJ2rc9gVQ6R
 MVDLXCphqtl+AjJG4HEi12Xmb+ye6oTxCLN73+DzWSWsU9CTAN+TLjLUWgEZkvOo9T2/kPCQ
 KGqCbQgKgZP09KPJLZXZI6hsVITXOv4PfzaYmSsiyG1BB2SwaiLYpascGIYmG3ZCU4Zg0UQ8
 GyAOAwWGCisuSTdASZoGFapZFnjtaF1r3iwT2c1yRuLZgtvzf79/B8egviVULUL17YFqA8gr
 jx7Wlinm5r0Ft6BrkxFdbpVZdcV4VFd1GufuRY5doe6Lr5rmkUXWw9stkLqkRB2FsNNndV5g
 mktyV9KM6uD2VVHfnu7wJX5IPXrYlK62Vj7c7LN33na0dCL6uEK6f8irE7ksh3vHU0npSY0m
 +JJ2meRs82ZRDEZVoj8Bx5fH3lSorjbZnJ4/IbIzTh3NrHytDbe2tUvDe9jyxC6ft4ZPrnXX
 BTqHZg8AM6jYPcvh0DvdggNafhO76scO8KgauvA3a+gJuF7mzy6y29A5dM1yVqCohJ1UfWAx
 JMZ27ed1wqDWS37iQK5rtvysYRFYywCWG++wjLjH4lfeut5eoNYQXy2LZiPz85lz4XoR2Ye9
 FOnAAYe39S1fBOJc1Hn9QlR01kH53mmkjG/1Dt6j3ciqa/3MDXm5ePkeVJHP2dKQDInllLwO
 c2viMhcWkG0bg8vnR/j5EDgxqEdqr4tZ2/UCVxFeST7NQQAGuO5q6aCbshT6ZgprTQfUeKyZ
 kqfQ6L8pB1S2j3qHm9XzjQ2Pz+wvZCxkxt/gWObZHF9yRiRMdls3hL34N3aWO4X2zsNXi5jj
 jfLQFO7Opjh/NmZkYvCrvHrT3ioBfgxOWHgyYKNsjf+5HU/WEb5wK/1w4C7V1Fqi3yetZEiT
 yjDoRfib5O+0q27NbkiZUx0HBrn7NI8HIhik4w2jZVW2H4Ah5zT82BU9AW7edhdx6/6a2IAA
 DARxNuAqhD5w0hLKnOP2pK/U3SW2Mx6YNemJGgR32huiqICQLfR97FCkSZv9xCgsRnUSfx8m
 CoNj/4v42QdmOYHpEwmySDXUdVwVQFIeCfrkRqP9dW3qq5aMX2ufbaH3017hdm9DbuGr2mwQ
 V7Bc4w5VW9158R7axfX1WHrr5rjYJ/WZM4SsRudl1HBifJUIdQ/jKhCiS1iMGP79Xorroxzx
 QRyxpSSuImBNnUr+aOyGBlDMTPpIcgU/3nhgL1fkcCfw420Vsw6XGpUGsK1EbTxQGhavO+CV
 U7GCDAmr3aHBbfTVRSS7ktrtTOHEpymMW2WOGhMyNxjQBeHI0kMyAsQXTg8gts4DlXzn4q+L
 wEgu2xXvw6i+X4ugqpyOhLyU3nSvlKtYzYwE92EKQZOqxpF/wHTONCf6eR6G2dZ+IegpUqDM
 D/+BUwAAGcXV0iDH12mMKOp4IyK6/SDA8K6Lv3TcfOLqOdEUOyPy47p2YxjtWXpVI3HLjx5A
 vs311AWF2hlAMHxnzQJVjxRkiPGdcmAoxmgvCZwq4rslZajEBKq7oyJBbxINNxp8B3jmqaPO
 dmbgyNhICpZ3JcBljfYjaIS11kIh2RyZiGgRP4e4DXVQvuayco1R1YLLjl+P8xS4+cg0xlRb
 ITF38jt2Ocwj+ZpWQ4eEwO+3Jj0OYpTczv1cVrDAAzj2K2uHTTQ2Im3ZKq9TeYVl+BIr1irv
 i7dFUb/PzOFnj2vVha1MOgKgjvJdBBZvYi8dF5qBw2BBJr+bQanNdZskTAs6bk1gG7ac2sdO
 iJ7aERDsvub6iYQjvhkGmNH52ZoNqHdwGDGsK+Bd8pQ6KsxSi1v8oASqGw30b5U8D1JSLRul
 S3eo8Qv61Cqn++TyyZ2BRpDrjEYzImPvEhkJeDY7swZAjCbo1RUsDnWUkRQ9L4HQpX1tqtdy
 8bCjvf2ITZGqJfP+NcEQtPTMISBOWYgNhzgHHjVChEERHilLzK65QQVnfeM+3mStpV/pILrn
 c9EUqNAUXQxF/UHGgJgHdcYJ4xwUC9imrmexp1thzL2vFzKScNWs4qSHOqVGunqIS2FgKNsY
 xoO3KO+KIUYLIrg3EJ+LFJ9mc6ZfiiYFcAIqSpnYAgupUxL+3UrVWw/1XXubQa16WMSH/q5z
 VYmzxFzauM3+HLw8k86cxDU8TAonhB7yrCHyXiBNST8J6CqUcRKBjro4gIvZ4jjTV89bBXuz
 xU/cmibAesM0/05JTojzQbYvdEn8R90SaxCfQ9WwPCcffIz1lpA7C6gwB0ejQMgIZ9jkhY6N
 5utpGhHwAVtcJg+IqmCfMKhIXBUh6STrmmt1+srxxQZKVpL+2SXKndghQ==
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:hSN7wqmQBftvja9K4erR9iBCHOfpDfIo3DAbv31ZSRFFG/FwWf
 rBoB19726RtN5yMEtLpTnkAsS9qBznlaKdjbN8AV7AZniChILLFvAA0WKK+VSJcBEWndQ96U
 4PScdD4aXLfDpHZN7BkW+F+sgbsb66zJw=
X-Talos-CUID: =?us-ascii?q?9a23=3As0lby2m92H62kFs1/xV3KRn7PKPXOSGC6inqCGO?=
 =?us-ascii?q?mMDZ0R+CwWQGZ2JlnofM7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AXa821Q80QUzFLZb006zZnfWQf/h32ZunU3kHq7E?=
 =?us-ascii?q?psPHaFi9CNxajrg3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="164937764"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDH2c6COH+RqYQ4Vt4Pcn6L9dWyZhYCSdjH0pm?=
 =?us-ascii?q?A7/w5NPS8aOsnWta+5ojieGrgBb8s690+nPnvzBOD/2UDR9CrheVVh9q?=
 =?us-ascii?q?OT0ssgvMhiOam63ORY5pk7KN2epxizn2Jy9WZl0/ZGzEdqz4GIG1Llb5?=
 =?us-ascii?q?UFKuZmJ5rFotnAfpy84me2IQ=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail3-smtp-sop.national.inria.fr with ESMTP; 07 Dec 2026 10:29:18 +0100
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1E05F20B7178;
	Mon,  7 Dec 2026 01:29:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1E05F20B7178
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infradead.org
Date: Mon,  7 Dec 2026 01:29:13 -0800
Message-ID: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: julia.lawall@inria.fr
Subject: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3831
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/mvX8vUZbcwSkCb7X_3BY2Q>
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
 scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci

diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
new file mode 100644
index 000000000000..26c2bd3f16ee
--- /dev/null
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Check that CPU hotplug state names match their cpuhp_state phase.
+//
+// Confidence: Medium
+// Options: --no-includes --include-headers
+
+virtual report
+
+@r1@
+identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
+expression state, label, startup, teardown;
+position p;
+@@
+fn@p(state, label, startup, teardown)
+
+@r2@
+identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
+expression state, label, invoke, startup, teardown, multi;
+position p;
+@@
+fn@p(state, label, invoke, startup, teardown, multi)
+
+@script:python depends on report@
+state << r1.state;
+label << r1.label;
+startup << r1.startup;
+teardown << r1.teardown;
+p << r1.p;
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
+        expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
+
+@script:python depends on report@
+state << r2.state;
+label << r2.label;
+startup << r2.startup;
+teardown << r2.teardown;
+p << r2.p;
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
+        expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
-- 
2.49.0

