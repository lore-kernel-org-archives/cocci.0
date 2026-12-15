Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07FA606A31A
	for <cocci@archiver.kernel.org>; Tue, 22 Dec 2026 14:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ShQ+rbTC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:to:cc:references:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=CMRkpyPkX+wEESEtZ0MyNBElDBYsfPiYYt5oIToOdRI=;
  b=ShQ+rbTCOabCyYnDPU5QhUEn4ycYnJ4BDTYOS1lERTg4JVEVAt089Mct
   ks/S2usZfEsOEhFNW471j8ljKwaLsxfp4w2dA0kcbxoiJ9e07ZwnoJZII
   VJj4/ChJp40c5ZArnJv1VjagRaKNErcE51BesCVBCiRGA5Go7A532v8Gz
   0=;
X-CSE-ConnectionGUID: oMxtz4wnT4SJ5gnW1WlPsg==
X-CSE-MsgGUID: xaHwDwFsTGabqAAST+xLrA==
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
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311632026"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 22 Dec 2026 15:06:43 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id E91C382291; Tue, 22 Dec 2026 15:06:42 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 6019C80F19
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 12:52:13 +0100 (CET)
X-CSE-ConnectionGUID: jBjxq0XxTMWhdxQTU6uNhw==
X-CSE-MsgGUID: gJdbYHq7S2Ws0an19A0h/A==
IronPort-SDR: 6b2129ec_dhyrLAjMHlyDzd/05OfWm7KkcGe11MlqYJ7HXIB49EvDApu
 s3IPH+1amd6gLziEVJfNlmzW/vnGqVU0bKZ3WBg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HAAQA2KSFrgAwR49RaHAEBAQEBAQcBARIBAQQEAQGCE?=
 =?us-ascii?q?IJBgQtgNAQLSYRaj1OBdJQCiQKDUQIPAQMBDUQKAQIEAQEBAgSEfgKOJQIeB?=
 =?us-ascii?q?wEENBMBAgQDAgMBAQEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQE7B?=
 =?us-ascii?q?w47hk8NjBoBgSSBJgEBAQEBAQEBAQEBAR0CDTpEAgEDIx0BAREmAQ8LGgIYD?=
 =?us-ascii?q?gICVgYBFAEBgn4BgiIBBhABAzcHDQa8SYEygQGCDAEBBoJr2AAfLCJdgWsDB?=
 =?us-ascii?q?hWBCi6FdIJuAYViGjuERScPgVVEgTwLgno+gmEEgV58gmCCaoImgQyaSlJ4H?=
 =?us-ascii?q?ANZLAFVExcLBwWBJUMDKi8tI0sFLR2BIzsPCBEeWBsGBRIgKkBDW4ESgQNbg?=
 =?us-ascii?q?SsmXQECH0QtFYF1AoJQgSMCWwIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1P?=
 =?us-ascii?q?AkmBDsVDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJxwbFw4CKAYVI?=
 =?us-ascii?q?QuBCRoFB20HFycHbT03CgsZBD2WPoMggTlGgXeWU4xwon40B4I5gW2BaQyKM?=
 =?us-ascii?q?ZVABhMvl1QQkw+ZCCONaJtAgX8jgVwzGiSDNlADGQ+OIj6DRDPNSkcyAgE6A?=
 =?us-ascii?q?gcCBw4DC4VEAQGMVoFOAQE?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
 Yl2x0Ac9SRdDn2kqSj/KxB7bSpaKivm+081
IronPort-HdrOrdr: A9a23:LbssGKwoTslXONW5pHFoKrPww71zdoMgy1knxilNoNJuA6ulfr
 OV7Y0mPHjP+UwssRAb6Ku90cy7LE/02LxUxdJUB7etWwH6pHClRbsI0WKM+Vzd8kHFh4xgPO
 JbAtBD4b7LbWSS7/yV3CCdH8w7yNeKtICun/rXyH1gJDsBV0gI1W4QZTpzUHcGIjWubqBJca
 Z0iPA3wwaIRVRSSNinDX8YWOX5q8TMj4+OW294O/dq0njssduygoSKbiRwMy1uLw+mStoZnV
 T4rw==
X-Talos-CUID: =?us-ascii?q?9a23=3ALDeVyGp2JUR+fNkpcXPU8dXmUcIPcG3ElEfAH2q?=
 =?us-ascii?q?HCWp5cYGoF0K2+Lwxxg=3D=3D?=
X-Talos-MUID: 9a23:EX9cmgQoYG8k9xLNRXTjpj1oBedxvJ/0N1tVmJNf6uDcNWtZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,103,1794870000"; 
   d="scan'208";a="165727435"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFVcQCXVM1Tlw9XXm6VQ+2V+FeMD+BoySAgKL?=
 =?us-ascii?q?cwpBGh9xFV6WMyvaTOIyp/lGKkWB8xDVJrH5SROvk+FEJevq76e6fFOR?=
 =?us-ascii?q?QqtSg4BWT//6ZlNKTcbFZGFe+eyOauZIuR+FEr1w3CmExFoIzL707+L1?=
 =?us-ascii?q?3HGFSi3Uk3fZanOS3XMG31vg=3D=3D?=
Received: from mout.web.de ([212.227.17.12])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:52:13 +0100
DKIM2-Signature:  i=1; m=1; t=1797335532;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:ivLWt4nmoWPWV51yGLVekxnAv9Uf
   YQNGQl48Dgs+M1kwVj5kD75dCzHjcBEZ7TIlkyjuK1yfvWoaOHKgd5VG8nd0L90mgzZ7nAW4+Yi
   4s6cvB74pVfnpDI2k6ovl5UyN5FMIzkYYyc8LqyeaeSsDPExedoau2C9zer6LB15X592m0MEaoU
   jpojA7k8f60/5aKL8PQj5xY5gD/z0LA1gLyEKx4YJBJYSA2Wv0bnp/8Caarqet9VqfpQtf7OI/D
   MRYYSqQAev/JM0qBMzw5RKFU93VhOsH3uVYcMDM+iCOCTKKpKahSTy46Moaya+YxV4NnJ3Ih6vF
   ymlNI3Z3/LWjxw==;
Message-Instance:  m=1;
 h=sha256:
   jQWlwt9S8HETTy4mAsGf/+p5G50mlz8lCjJn4aDpoPo=:
   CMRkpyPkX+wEESEtZ0MyNBElDBYsfPiYYt5oIToOdRI=,
  sha512:
   my051fenG7vuU27DriR33abVL4KfY3oM7LAzs2XhOf2EODdOHvn+7rdedp7PTVJDLfxWQVMS2zc47NWIShGU1Q==:
   NRV5aTtQYpzHIFtUvT9G8Z0mC1XnIEKGyon4qcaUqdXasL5YbmYAXzfQWdvPlbbjT8xRsI+/D6cKSl9hYPq5Pg==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MN6Bb-1xvvos3Q3x-00J3QD; Tue, 15
 Dec 2026 12:51:23 +0100
Message-ID: <d14cf248-df95-4d6a-9950-0af6ae63eaac@web.de>
Date: Tue, 15 Dec 2026 12:51:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Markus Elfring <Markus.Elfring@web.de>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>, cocci@inria.fr
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>,
 Peter Zijlstra <peterz@infradead.org>,
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 Thomas Gleixner <tglx@kernel.org>
References: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
Content-Language: en-GB, de-DE
In-Reply-To: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xwyUDdOwnx7Qxlok4uoz1TS2U+hlqyZupfHZf5cgnNJNpdBGCHE
 8ddejK7a05Ds6obyE2FKc4PEqPGMYeswX9shKt9x/1idD9tzct2AjBzIoHO/x5V0KiNix1R
 TKNjlKYxpBsxjWjPcBfFvldtFxkxgjf4avy3aAXFrlCKOxo7hTYJ1mRog/3wWDTpAQ7wxXp
 sflO6yWwavdG9xutJyq4Q==
UI-OutboundReport: notjunk:1;M01:P0:KcDrOirWo9w=;SFOw9Ojyz9IuUW5lC9buZQnz556
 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
 748X0e/AWiDg=
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3849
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/eLIECBpYZzSU6VPELXJ1fw>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> Add a Coccinelle report-mode script to flag mismatches between the
> registered enum cpuhp_state and the state name suffix.
=E2=80=A6

Would you like to improve consistent usage of a programming interface?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cpuhotplug.=
h#L26-L32


=E2=80=A6
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,78 @@
=E2=80=A6
>+virtual report

How do you think about to support the operation mode =E2=80=9Corg=E2=80=9D=
?


=E2=80=A6
> +@script:python depends on report@
=E2=80=A6
> +PHASE_SUFFIXES =3D (
=E2=80=A6

I suggest to move this tuple into an if branch.


> +n =3D label.strip()
> +if n.startswith('"') and n.endswith('"'):
=E2=80=A6

String literals can also be filtered by the means of the semantic patch la=
nguage before
by using the metavariable type =E2=80=9Cconstant char[]=E2=80=9D.

Regards,
Markus
