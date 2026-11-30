Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F85606A31C
	for <cocci@archiver.kernel.org>; Mon, 30 Nov 2026 13:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=UFhfsQsG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:from:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=Ut4mftNjMx3+FJE3wYq2MXRKstW+r4YPn3kcSuQ024E=;
  b=UFhfsQsGYhik6DLiQwuFD1g5h28SWhrMQXMXX92mDdFUQABdSzghB+HS
   rtjvIwR+v77opkHGNOug6cFFWSlYXrrvEX60hWo0kL6xfXQH3UHMdKY5O
   AI69GU4B58964z4Ec/jaZQAi6wmjqY4O2BQE+6Jdjz1m5+op3r/L8U+VM
   E=;
X-CSE-ConnectionGUID: J1l3ljZdQOmTGivQyKHxoQ==
X-CSE-MsgGUID: dx+Yu5v1RPOputG7f0KrDQ==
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
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="308047812"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 30 Nov 2026 14:06:21 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id E101682D20; Mon, 30 Nov 2026 14:06:20 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id B1E6181749
	for <cocci@sympa.inria.fr>; Mon, 30 Nov 2026 14:00:13 +0100 (CET)
X-CSE-ConnectionGUID: Z4+rNrzhQmuH5JEmwD7KrQ==
X-CSE-MsgGUID: 1VjJraOeRHOsPzppDIu9SA==
IronPort-SDR: 6b0d735e_BfhKb5oRpokUa2WA/D5+vMR1CU/TROjX4rqaNJVeWbYRise
 i1ZWJE2a1kj88RRBmfScO15N/jotPTAuIb9vkYg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0GBAAAAcg1rgAwR49RaHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?wQBAQsBgkCBC2A0BAtJhFiPU4F0lAKJAoMUPQIPAQMBDT0RAQIEAQEBAgSCC?=
 =?us-ascii?q?4JzjiYCHgcBBDMGDgECBAMCAwEBAQEBAQEBAQEBCwEBAQQBAQECAQECBAMBA?=
 =?us-ascii?q?QEBAhABATsHDjuGTw2ME4EsXkgBAQEBAQEBAQEBAQEBAQEBAQEBAQEUAg06J?=
 =?us-ascii?q?AEBICcdAQERJgE0AhgOAl8UAQGCfgGCIgEGEAEDNwcNBrl6gTKBAYIMAQEGg?=
 =?us-ascii?q?mvYAB8sIl2BawMGFYEKLgGFc4JSHAEFb4VBg0mBIQ+BVUSBPIYkA4IsL4Jgg?=
 =?us-ascii?q?mqCJoEMmQaBShwDWSwBVRMXCwcFgTUzAyovFBluMh1wDCcSKRcvWBsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl0BIYEGgXYCglGBJVsCAUZBDgdFUwklQxJHJCIIEgkBExosC?=
 =?us-ascii?q?oEaNTwJJgQ7FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC?=
 =?us-ascii?q?0NtPTcGBAsZBD2VCIMVgT8Cgg2TbLMFNAeCOYFrgWgMiQqBJpU/BhMvl1QQk?=
 =?us-ascii?q?w4BmQgjjWeVYoVagX4kgVwzGiSDNlADGQ+OIgwWhBOEYMgORjICPQcCBw8Ch?=
 =?us-ascii?q?U8BAYxWgUwBAQ?=
IronPort-PHdr: A9a23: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
 bILTaJHEkM4HLUWBxY9dDTtCIh6VHUonOzC5PM=
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:j7hiyKGwcYqfShwFpLqFP5LXdLJyesId70hD6qkvc203TiXIra
 CTdaogtCMc0AxhJk3I+ertBEGBKUmsk6KdkrNhTItKPTOW9ldAQ7sSl7cKrweQfxEWs9Qtqp
 uIEJIOSeEYb2IK8PoSiTPQe71Psbv3lZxAx92us0uFJjsaEp2Imj0JcTpzZXcGPDWua6BJc6
 a0145snRblU3IRaciwG3kCWMb+h/CjrvjbSC9DLSQKrC2Vgx2VyJOSKXWl9yZbfyJEwL8k/2
 SAqArk+6Wlvci8zx/Xx0XT455VlNaJ8KoCOCWLsKcoAwSprjztSJVqWrWEsjxwivqo8kwWnN
 7FpAplF9hv6lvKF1vF4yfF6k3F6nID+nXiwViXjT/IusriXg83DMJHmMZwbgbZ0Uw9p9txuZ
 g7ml5x9qAnSS8orh6NoeQgZCsaz3ZcZkBSydL7ukYvFrf2roUh9rD3snklSqvoVxiKmLzPWN
 Mef/00oswmMm+yXjT+onRlxsCqUzAYGxeLRVVHh+muugImwUyQCyAjtZMidrBqzuNgd7BUo+
 vDKahmj7dIU4sfar98Hv4IRY+tBnXKWg+kChPZHb3LLtBOB5v2ke+93JwloOWxPJAYxpo7n5
 rMFFteqG4pYkrrTcmDxodC/BzBSHi0GW2F8LAT27Fp/rnnALb7OyyKT14j18OmvvUEG8XeH/
 K+IohfDfPvJXbnXd4h5XywZ7BCbX0FFMEFsNcyXFyD5srNN43xr+TeNPLePqDkHzooUn72Rn
 EDQD/wLsNd6V3DYA60vDHBH3f2PkDv95N5F6bXu+AV1YgWL4VJ9hMYjFyoj/v7YAGqcpZGCn
 eWDImX5Z9T/1PGiFrg/iFsIF5HAk5e/bXnVGkin355D6rdS8d2h+mi
X-Talos-CUID: =?us-ascii?q?9a23=3A45YinWh8EyZ2MYfw3lI2QG5wOTJuQCGe1lHKMU+?=
 =?us-ascii?q?BDHtJFZ+4TEC8p4B+qp87?=
X-Talos-MUID: =?us-ascii?q?9a23=3AU3zrMQ6sEclDZoPx96Pr9xiJxowx3aaMEkkqnK8?=
 =?us-ascii?q?mnNK8JzRoFxaA3Q+eF9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="308045265"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFB0F81hrvTC7Xm7fMdRmoDQ53s0JekAtfMxT?=
 =?us-ascii?q?7tLNjVOUHTeu/aPer7RlxbVdNjwWObUhJvVYqmT3TxeTKrY5G7nTsCJs?=
 =?us-ascii?q?zgqtUFqL32qFmwTvRoAJkk3e1SMK+jEVPV1GznBvVxOhrw0glZLBfjy1?=
 =?us-ascii?q?ykPRB7KIx3ynzeOsX6OMUSSQ=3D=3D?=
Received: from mout.web.de ([212.227.17.12])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:00:13 +0100
DKIM2-Signature:  i=1; m=1; t=1796043612;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:YRlplFPWX6qUnpHD9z5Bh6gkxezP
   eTHSE6hxPnn2Om6ynJXN2jYfJuox3PBZsStzZLnNq5NlELZkUxkwgWEvIKFoYe8ENgAlqy7K00m
   ZLZ+G/rIzuKKf6gm91smqplKsMESUAn9TlJTlyOheVbAN959pxbbJGyfbyUHTCWditY6yG4NpIQ
   RyIP0+GYIOy05/dau1QFRd+Gc/X3RXA6gXSR+uXsR9OKyQU/Xvn6xAXodtyimZskpyLiNBFPX0g
   x6ASfaCA7EcEiwcC+UPWl3k3Ao2UpHc33JrCkqEpR8xY6ZPWrBoL0WToAOyUf6NYLuWpojSRxhD
   ihUwMqP9MS04RA==;
Message-Instance:  m=1;
 h=sha256:
   GTgMG/YfQlpOtZP1NQtvlmANkAq4+374ATK7Z6H83ao=:
   VSczPr1iN6tHi9cAO1bdoM5bCezLW2Q+qj/HaSQYOOE=,
  sha512:
   fzk69PdcuDKs6PkZBs2M/Ocmea4y/WYI1Ry5azfxMcwV/IZdmzLrt8BEZk7VU8ihqDZ2O6i/d9Ry2GBB7dBO5w==:
   C4K2WMsb8PlBotcBE/fl9QAPRyskiUtfk3+0giV7lU3jiLpOqk9qrasKpL0pr0l9WcoiYfkusa2OV9q0pp1fPg==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M7epr-1xYpnN1K3R-004TkR; Mon, 30
 Nov 2026 14:00:12 +0100
Message-ID: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Date: Mon, 30 Nov 2026 14:00:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Content-Language: en-GB, de-DE
Cc: LKML <linux-kernel@vger.kernel.org>
From: Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Vs2LHprNcbk/t7y5bmqigSwPNkVlx03WostniTVRVGSYwDCYmhW
 9SMnOl+gQkeENa2bakBpMcQntemK9GvUvq/carhctyqVlLkHRQ2gdkVUfqOX8dn1/2EubRA
 hGDiln42tWFskPW8++Xvkrh53yi27fSsuttaIvXTKXnx0OaRRId/xf5HznrT6bSob0EISt4
 8+Pv/44t2xu9Gu1IwKV3A==
UI-OutboundReport: notjunk:1;M01:P0:bCNBlZfCU9M=;uoyG4QrIn81NtUJWTCj0QoD42RK
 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
 aJfeve6jB0o8yqniLQ==
X-Validation-by: julia.lawall@inria.fr
Subject: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3824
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-11/07K_Hkz4apiucL09C5UK4w>
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Macro and function calls for which a return value is not assigned to a var=
iable
can be found also by a script (like the following) for the semantic patch =
language.

@display@
identifier i;
statement s;
@@
(
*i(...);
&s
)


Some developers and software reviewers care for a corresponding topic.

CWE-252: Unchecked Return Value
https://cwe.mitre.org/data/definitions/252.html


Thus I suggest to refine case distinctions accordingly.

1. Identifiers can eventually be excluded if they would denote items
   with the return type =E2=80=9Cvoid=E2=80=9D.

2. Identifiers can eventually be restricted to names that would denote ite=
ms
   according to non-void return types.


Which structures would you choose for such data processing purposes?

Regards,
Markus
