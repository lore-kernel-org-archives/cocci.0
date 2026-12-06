Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3F7606A31F
	for <cocci@archiver.kernel.org>; Sun,  6 Dec 2026 14:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=iGuWhBbQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=content-transfer-encoding:from:mime-version:date:
   message-id:references:cc:in-reply-to:to:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
  b=iGuWhBbQ3t2N3I18o0FhBChm0I4XPwMTZ/tNQemHrobEyCwdDI26/Ac3
   5Ht0oKDR+nV8QyzJ5FsF8BKLTpzDYhpAxswAG274L/2MA4Q7JEGzUX59q
   MHnzGE3gVmisgJPJetg42e6ia80DHl0Ze+i9pj6MHMf18c2Ryg59hqrHr
   g=;
X-CSE-ConnectionGUID: WOBVwjefR46MqspUy8aPZw==
X-CSE-MsgGUID: Clq4bgFiSP2nZ2Cv3wA8og==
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
X-IronPort-AV: E=Sophos;i="6.29,82,1794870000"; 
   d="scan'208";a="309131641"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 06 Dec 2026 15:37:35 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 3401F813AA; Sun,  6 Dec 2026 15:37:35 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 8A7C2806A2
	for <cocci@sympa.inria.fr>; Sun,  6 Dec 2026 15:37:30 +0100 (CET)
X-CSE-ConnectionGUID: SWzIPF4NQcKPRJcR/SjTTA==
X-CSE-MsgGUID: WBxlgJ5OTQatUOgxK67MWQ==
X-IronPort-AV: E=Sophos;i="6.29,82,1794870000"; 
   d="scan'208";a="309131632"
Received: from 37.120.43.178.dyn.pyur.net (HELO smtpclient.apple) ([37.120.43.178])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:37:30 +0100
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Julia Lawall <Julia.Lawall@inria.fr>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Sun, 6 Dec 2026 15:37:19 +0100
Message-Id: <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
References: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
Cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
X-Mailer: iPhone Mail (23E261)
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Julia Lawall <Julia.Lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3830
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/hmBJ18XkzzpZbOXY3dF-5Q>
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNWANTED_DEVICE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 6 Dec 2026, at 13:52, Markus Elfring <Markus.Elfring@web.de> wrote:
>=20
> =EF=BB=BF
>>=20
>> CWE-252: Unchecked Return Value
>=20
> How will development interests evolve further if it could be determined al=
so
> with the help of another script variant (like the following) for the seman=
tic
> patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D con=
tains at least
> 75 function calls (in 35 source files) where the return value was not imme=
diately
> stored in a variable according to a single selected identifier?
>=20
> @display5@
> expression var;
> statement is, es;
> @@
> (if (request_resource(...)) is else es
> |if (request_resource(...) < 0) is else es
> |var =3D request_resource(...)
> |
> *if (request_resource(...) =3D=3D 0) is
> |
> *request_resource(...)
> )
>=20
>=20
> Can any coccicheck script variations become more helpful for similar use c=
ases?
>=20

I don=E2=80=99t see why you need both of the last two cases. Why isn=E2=80=99=
t the last one enough?

> Regards,
> Markus
>=20

