Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9977606A31D
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=rAPYWlco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:to:cc:references:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=;
  b=rAPYWlcok4BU2O+KfQLL9iVg6Rlqksy4oP9DYCfUcrByobt8NPYVbylO
   Eoz3ss+tdKT/o8yULjVN9hGIurRI527dvaTyIsWAVoIl1gIHnodF8VxB4
   UU5k9LOYa6a+WGXXsZTmou1XtVyWujEgPXRPcYDz2lCXOx9ymsqJHaYfw
   Q=;
X-CSE-ConnectionGUID: T5ImPyB2TieF/2MErWR9ag==
X-CSE-MsgGUID: NRvMiBa9ShC7ZF89sRuqdA==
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
   d="scan'208";a="309219470"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:24 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 101B981B6D; Mon,  7 Dec 2026 10:35:24 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 10C088058F
	for <cocci@sympa.inria.fr>; Tue,  1 Dec 2026 19:00:29 +0100 (CET)
X-CSE-ConnectionGUID: nVpwzxR1TaKS6qSlNRwGKw==
X-CSE-MsgGUID: Ik/9KgM/SRSDhw/o2/ga8A==
IronPort-SDR: 6b0f0b3c_sudwG6f32vZnVq/sDec5fVE5Pw0nuIYQF/EuOxBnFmkh4yH
 dXvT3ewoAB0kic8USo//TmREL25D/b97jpNFIVQ==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HDBwBdCg9rgAwR49RaHQEBAQEJARIBBQUBghACgj+Ba?=
 =?us-ascii?q?zQEC0mEWo9TgXQwi3mHWokCg1ECDwEDAQ1OAQIEAQEBAgSCC4JzAo4kAh4HA?=
 =?us-ascii?q?QQ1BQ0BAgQDAgMBAQEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQE7B?=
 =?us-ascii?q?w47hk8NjBOBLIEmAQEBAQEBAQEBAQEBHQJHRAEBAQIBIx0BAREmAQQLCxoCG?=
 =?us-ascii?q?A4CAlYHFAEBgn6CIwEGEAEDECcHuzKBMoEBggwBAQaCa9gAHywiXYFrCRWBC?=
 =?us-ascii?q?i4BhXOCbgGGNYRDJw+BVUSBPIMFPoRDTS+CYIJqgiaBDIJRlmBSeBwDWSwBV?=
 =?us-ascii?q?RMXCwcFgSUQMwMqLxQZI0sFLR1wDCcSKRcRHlgbBgUSICpAQ1uBEoEDW4ErJ?=
 =?us-ascii?q?l0BAh9ELRWBdgKCUYEjAlsCAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?gQ7FQxbDAsaBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOAigGFSELe?=
 =?us-ascii?q?209NwYECxkEPZUyhC2CXMZNNAeCOYFsgWgMn3AGEy+DcZNjEJMPmQgjqSWCA?=
 =?us-ascii?q?CKBXDMaJIM2UAMZD44ihDXOCEcyPwcCBw8ChU8BAYxWgU4BAQ?=
IronPort-PHdr: A9a23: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
 Kc=
IronPort-Data: A9a23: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
 ewjFrbM0tRdD32nqSv/JhB2vAu/+s7n+w==
IronPort-HdrOrdr: A9a23:hweLIqPRCFuFpcBcTi6jsMiBIKoaSvp037Dk7TEXdfUnSL3gqy
 nIpoVg6faUskdrZJhEo729EYSjYVeGsaR0744YIKu4UGDd01dAQ7sC0WKP+UyEJ8S6zJ8k6U
 4CSchD4b/LY2RSqcrh+gG3H5IBx8Ob+KejiY7lpUuFJDsCA85dBkVCe2Cm+yZNNWt77PQCZf
 6hz/Zm4xy9ZH8QcsO3PXUdWfPfzue7664OLSR2ZCLO82O1/E6VAVPBYmSlNpxyaV9y/Ys=
X-Talos-CUID: =?us-ascii?q?9a23=3ANAIUxGj8UJbohhmaRkqBwXTqbDJudEPF02XAGRa?=
 =?us-ascii?q?EAEVSFqSuTXmq54xHjJ87?=
X-Talos-MUID: 9a23:XxjOHAtggEMph3Jfxs2npTIlZeRnxuOVMnshkYpBvJPDOiUgEmLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,245,1787004000"; 
   d="scan'208";a="308364406"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDE1jbnyaCpVjUsuGBkGG4MGr5yy9TT+A28W1B?=
 =?us-ascii?q?871yhy236dw1MdgasIDwo8P7TJudotvewQYsWZ5ZrkT3doeG26SktFbT?=
 =?us-ascii?q?QYvl+9u9ML9OvaOKUTE29gulpLULnE6TLxNPg1q+IXpmlxT25gUuxLEB?=
 =?us-ascii?q?NbGEwMSEsKYf6p8HahF/NqRw=3D=3D?=
Received: from mout.web.de ([212.227.17.12])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:00:28 +0100
DKIM2-Signature:  i=1; m=1; t=1796148028;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:ZWVY6qTMXyfPpI2xwRFACNGZ16/x
   KZ4rBU9u1ak9fuQUpwaCYxlli8Lvgrn1pUoivzMrR4/4+PRrh5mPvn2K2yKannklmJdSU7vpcw+
   tioNmSHlN6NRc4BGGjUUFSAWqbKp998DMz1vMVgCyjEnUQC9WuQMWrvyukhc9uyJB7ujGZdt5Po
   nt8EJw6CxRYepGNKflIpsXW+c2f2FoEZPGF35s0n3GHFg3XbO3p64ZPMR8jqd9NBu1jQvHcmN8F
   /AmtPX9TJnKGtBahRVtNCf2OpHLo8DX0/FCMdjXgsne9tNzLBGM+JF1P9r+ovOzZRK/fCKb8ciX
   ZZX2zjdLtWu3UQ==;
Message-Instance:  m=1;
 h=sha256:
   yGGwcd7I52q0v21rAG+d4jgBVJod3zG2UB3XK204qUM=:
   e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=,
  sha512:
   ERBaCUvkr3RCbMoDVvY3ze432RjsXVQP1aATORMfeIeY+ROVi8ERmaglXolDUNINvxwmNuHm2FlA3Dkc6FBCbA==:
   +lE9JE/AvNiHzEggvSAOJuEXVAm78z/Eh65a5buYpBUKOyI/YLhBEqCokR+7AgLkrJeaJMv+dNmg2su1NwVuaA==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MAtsZ-1xennH0tDd-00FoxE; Tue, 01
 Dec 2026 19:00:10 +0100
Message-ID: <0a6b804a-94ef-4c65-b2f1-efaa4daeab2e@web.de>
Date: Tue, 1 Dec 2026 19:00:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Markus Elfring <Markus.Elfring@web.de>
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Language: en-GB, de-DE
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ptFhEDkipk6o4xvKGY6iRi/KY3b7UPjv5v06eDXVZBSrVvcohRb
 FUoT/mHzfFO9jA4lrXmFFAP7Qi7qehzWWxmhAqbrCMVB5ElYMUhszHUi2o36bteYMyvpLGD
 EFenQ5Hr3vmsS63+IsWCv+HSZ7c1boiClfJ0D4ZemoWHwNhxPhjUWzr0MHksjnd2XH87pcx
 HuSifLpSHvCA7yaEVe/Ew==
UI-OutboundReport: notjunk:1;M01:P0:BuqEexTU8g4=;C+e6fRbF4a8EIM0WYEUJw2QevvU
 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
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3833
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/bMLPNrVMpyjqiqWA3XkERg>
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261130=E2=80=9D con=
tains eventually
771 unchecked function calls in 402 source files according to a single
selected identifier?

@display@
@@
*pm_runtime_get_sync(...);


Will any related software tools become more interesting accordingly?

Regards,
Markus
