Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B35F606A31D
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lC/bGnjl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:to:cc:references:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=;
  b=lC/bGnjl5mwFe5KrCPadowm19edL5uofcFPlpPS5FQAn3b2eq/UeyjZo
   J3+IjZ8EZKTJ6Xdw5f4XbBOb+2s3XgF6oYv8vaF+fwGj5EdjOULBnSh2f
   d4ZVGNqKy4V8BpgUkwCGwUSn4bQ5b45AEdmyqTAhPCozzq3Klqc3T1man
   4=;
X-CSE-ConnectionGUID: SY82oWaXQb6NaQA4OLqCXg==
X-CSE-MsgGUID: WFEyv30hT1abM0Qlm1pf+A==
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
   d="scan'208";a="309219549"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:26 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id EA1E281B70; Mon,  7 Dec 2026 10:35:25 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 3AB0B8142A
	for <cocci@sympa.inria.fr>; Sun,  6 Dec 2026 13:52:49 +0100 (CET)
X-CSE-ConnectionGUID: MJDfwQpiRyS5SotxMC+RGQ==
X-CSE-MsgGUID: uXEcrx46Rs6GXpTr6XWT4A==
IronPort-SDR: 6b155aa0_8Kr6QqqQq3ufLY0riMQPuM5QeAZPV2bAQAxSoOfRqacmiRX
 C5vS93Vv/zITQdhYXJcCjFT2DEEsKecm0ECm4Ww==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0GeBwDXWBVrgAMP49RaHQEBAQEJARIBBQUBghACgj+Ba?=
 =?us-ascii?q?zQEC0mEWo9TgXQwi3mHWokCg1ECDwEDAQ1OAQIEAQEBAgSCC4JzAo4lAh4HA?=
 =?us-ascii?q?QQ1BQ0BAgQDAgMBAQEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQE7B?=
 =?us-ascii?q?w47hk8NjBOBLIEmAQEBAQEBAQEBAQEBHQJHRAEBAQIBIx0BAREmAQQLCxoCG?=
 =?us-ascii?q?A4CAlYHFAEBgn6CIwEGEAEDECcHummBMoEBggwBAQaCa9gAHywiXYFrCRWBC?=
 =?us-ascii?q?i4BhXOCbgGGN4RDJw+BVUSBPIMFPoRDTS+CYIJqgiaBDIJRl1BSeBwDWSwBV?=
 =?us-ascii?q?RMXCwcFgSUQMwMqLxQZI0sFLR1wDCcSKRcRHlgbBgUSICpAQ1uBEoEDW4ErJ?=
 =?us-ascii?q?l0BAh9ELRWBdgKCUYEjAlsCAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?gQ7FQxbDAsaBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOAigGFSELg?=
 =?us-ascii?q?QsaBQdmbT03BgQLGQQ9lhCELoJcxk00B4I5gW2BaQyfcAYTL5dUEJMPmQgjq?=
 =?us-ascii?q?SeCACKBXDMaJIM2UAMZD44ihDXNZkcyPwcCBw8ChU8BAYxWgU4BAQ?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:qg1VBquBpNnxVUafPYNc88W17skDmdV00zEX/kB9WHVpmwKj5q
 eTdYcgpGbJYVEqKQsdcLG7SdK9qBbnmKJdzKswGeznZgnpv2O0MJpvhLGI/9SOIUzDH4JmpM
 Jdmu1FeaXN5DtB7foSgjPXL/8FzMOc+K6lwcfY1WpkSgtnApsL0+4RMG/yfXGeBjM2Y6bRf6
 DshPavyQDQHUg/UuT+IGUZVO7eoNDxmIvhegNuPW9Z1ODDt0LK1FbgeSLooyv2vgk/vYvLeg
 X+/zDE2g==
X-Talos-CUID: =?us-ascii?q?9a23=3AQkn0MWl/OqK22cVSjdZb+BU9ZavXOVj/4HnPGle?=
 =?us-ascii?q?5M3dSFYaSVU+10+BevPM7zg=3D=3D?=
X-Talos-MUID: 9a23:2Xc8nQSop1M1scWyRXTxtBxpLtc0vZ61Vm89iakc5fm7CXBZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,81,1794870000"; 
   d="scan'208";a="164885241"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDGLi2IodtTgdvJTmug67fHPjIDTKkTmywizFO?=
 =?us-ascii?q?AqFRSR8SQqwxUx8R/gg6wkstYwyPKh7CHxbRpm9MPAGhdVZMXpoI5Tch?=
 =?us-ascii?q?C9mciGN3LkJ6plguevWhbx1agUvJxC/dQO+jpbVAEtArswcIRI1uFuHp?=
 =?us-ascii?q?K8uARC8Pbgife6I08vGt03jw=3D=3D?=
Received: from mout.web.de ([212.227.15.3])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 13:52:49 +0100
DKIM2-Signature:  i=1; m=1; t=1796561567;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:BFfgVJAeip2HBztOEfLHxMQkQH3K
   AHeo+quHAtkShIzkD5zoNSZmzEc8jczMB+t9z7l1v9mGDKDIX52eH+CGbmOv9i9AvOtZm8iz6ic
   CAc0neQ3FPWOsT5qmSrCrSLif+lOStnEwOaHzdW97TDhT5zcR3MVCVQ0TkhP8QiQ8H67SPEACob
   FBbMGmJUHsicB2+2fJ4HV+ZpZv6tadIbCoAWeIT/gyyiakLp71Wot1lIOJRFhGYwPaOc3GCneqZ
   ETaMvHh6NGD9mOu/8Uo49DeMTzKFj267iEyGx93XQWFqixUVsnZAWGr9WzWmuf7GazX4pAz4LQs
   zTHbffY0gjlyvQ==;
Message-Instance:  m=1;
 h=sha256:
   Cu9y3fuiRGh2DKdf2iOJ8s2x6V0ZU3Gq0FIzISpiZCE=:
   mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=,
  sha512:
   Q71B1dPtLc+BFfvDF8BBFOSEiysJgHxgMvOr13F3SSvqDiu1o0316zxclRqz3gWYsBPv9wCdLqXdrKTX6gp/eA==:
   zAkpcEJ4de5nZlJOPYrUzd/UqMjrNN1kLgpXMxNhZ6ynJAzCmH3F9NxRZdzXNFzBqbpXDOo24fPLJlpGgWeacA==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MG996-1xfhVg01wi-003crA; Sun, 06
 Dec 2026 13:52:44 +0100
Message-ID: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
Date: Sun, 6 Dec 2026 13:52:33 +0100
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
X-Provags-ID: V03:K1:++twgOA1BmHnfHt/QfHHB39Gf1RlUwJBKHmSwQMUvnLKVUgs0s5
 y4n7hPP4KEAJbNkeH8utCVqvKwnxwjIU4na1ogHfowxadeSxaZ8u22NvWACCZRXgzj9hxsW
 f56KbkViuVnxQ9eGV8tE4tNwspaHOS54G1eeClUCkl1OBJ23NG31Y9LDhoRvmcoqgYmkIYa
 nxWEJhSVVYiVN4dlA6eUg==
UI-OutboundReport: notjunk:1;M01:P0:3YJUU6bJs5U=;ldayo6g8wgHtnJRlM9KMVH13nZb
 9KzHZFx4dgxacazNnEskF2sIOGP/skDOjhBOaSGSkWsEYJHe5VOUH0xwWbYZWY6p5ayRGsuon
 a+Ie5Z2pAtljBYKwaoNeEJFnVS867M/e6utDf4QUDvaSmr0+iIO7MZUxlTJjt9um3ZXlrCwXS
 teZ9a+gN+hVPeCLph2vnbeqXtW9QH6iNKIaY7i24BIL+cDlLZ+kIOChR71NZTmvxa7wFBucOu
 2TFYTStze0F2SnoMvBrvwPV6s/E0+pH5j2eaDtqzgozUt3ykksz9q4OP8dQPiPc4+Stx6RNpC
 fNDRy0Pb+yN1GXrjHY4yfdHI7cGfjo598HLQg2U7NHWv6F4av7xQzcP1ObzVsn/LP7qOqc/lN
 yCKx140oa27jTvlEwKqZlP3QheL8ddblgAR1Rd4wkHwRftFFxsB2J+uGQiE4Iio2gKyYDN7Wv
 gji7BgoTW1MvCrOTzl/7lOC/8sSjvq7Qzf5mnEOPRUA09KrwaW8Hf3SwMJbeiEsNayofjyXAl
 6liiPbnoA3BKUNm4LsRzDJi0TKjXWN+9Mhe04ug7ACU/PqjV1XFyK8Ay+qZeNMFw3IZgWTqMV
 DdD/1824OXml57jhbYLQwiMqFpQbettgqTYsPCFx2ZP/WskIxue46zjCZ8Oz7POEMJO2QOH2/
 XELtMn3pnNOoSpM+M0DqB0+oVaIi4xJNVNR2lEjC31JTwGxokmjtjAOAe5dimitr/j9JoQzqY
 Ub45avciBY1liUswGXBtU0vNWb5XsV+j8piZuXdKp3cHUMX79M9/iClbHNc5g9MVWtYMUR6+D
 WloCMk+wuLmAsx3WDSXuMbla8CJNXiLBDX3x7zPDR/a5igL+r5IivWNFbTOc8rMT3pDPxPXIZ
 5MBdzulXcsFwJt5hFPAlRG5ty8asqIjFWxCdp64zCCz9z4Sfwv+jPbdjskddisz/rNst1UoOP
 EXHE51AUOzy8C7F2zbw5RkQG4AyzKIN+SCKe46TaR4KBKJok0hTVhVSQglKa437Z9iKgeVjfW
 IhW7DKic0d+XSwn3W9Yqy4lLSpLYFxA0dr6Sb2y65+aLIngVpAw6mCEhBgbj8P1ffHRsiZYG5
 jPVlZPoCntTZdXBpUhCIQ8uSXHKoECWcF9y7d16PozHSvAzfTF1gnd62I3G7LFXUayOQQlhbx
 t6+wOJ70iIGRwT5Te2mge3SLeUaUDj4HWCCz5yhSz8uJJcU4neJXe2LauVTb0e4z4LeyoPD5J
 9hEXxrana3b768IWmVF7pJrd+/Jfp+l/cAj0DxDbuiJ9kV89KtBEV+6OAR5v+hC3HKa1dmTer
 pMfQgkHIY5q12NXT1sH5UOqixkAjNXyJeRlMbF2r4oe7tnguPMz43/9rXsHDOLes2sVYOkPpA
 5D2JtZtObzNxGe0kOWVfxK883ofHuc3rswGNwBi5jxKQhBbHPzeBkZQwafmR//uhJ9lTQArwo
 GAFJvpbyOvfs9yXkkzjOlZk83qE+AphdCW7eDbgJw5AqGRo7ouxzsZT+JyIFS6vDZHdiaGc1h
 xWFwoR8Pj1KWEprEuYfG3WTKgjP+EtaNerRhO5sDt+6mq3H5YQr0MBtMubDncMROJDu/dgiso
 Nzy+3qJCqnbEz9pXBiyJXY7JtU+dQ1jWs8G3jy6/Ztrj2tIoxVHH1L90HC7NTzJlH+D+W64Pn
 c8FKK02hH4EpkIKzRw4GKXwYJ3LOHw8dxKgPJI/YIXl0CRMLP1yjQ7DFGuDIgXWxMkR/k9ewR
 6GIN2LaYDd8rl7R42NM5va1wl8gwOfWZMJZsiyUyP4tyQXWqABsN7kxhsAckYDbsZoQW1dpFi
 /PhL4nt4F/OWwNq6vakZYQhIRvj/5rYaW4FSlfN0ct0/6Ss7GBWtYGHqxIWAsKhH9xZP2HWju
 GR82oa1no/plbPGlYS9qs2Y/ZVx/Andi9YnRru3ppFOux4gAoTOsZ+hB2opCy/enT3dxJkROl
 9Eoz7NJ3SDqxR+nhrdjEEMF+RVUj6m178Cyo/FP7a5YUILlp/3Jio3srDqbBxYGy4Dh2Vm9jK
 nI1X1ALt5TSZzKRd/B4sVm1Ln0cbvHEZpz3TYLtFsXpQd0b/9ildPZNHzWF3qjEaKHISEEI0u
 RF4xcYMjp81WhJ9cXe8ZHXeL24clMAmr4XxhtyGMUIcEeyrWIlcvwxuD7t8Rkdhe9iiQGQkoD
 bRpssXmqSv+C1H8E3nyD0Qo0rTnEAo93PEOsmgFb6ab2eMy50smQDZqsThroaU/DReROFCmLF
 ZGPcO27IAdyOD2xmhal5udFTR2tC9oZ4q3qwzLWIZ7fkTB/KhjKqOwSm0vNLrtQoo1DRjWfKX
 Mi7khSkIRtC3BjTqUKoh89U4O4ahlMhsVYjY4H6uo43R/mfwgE+HEADaUrslQfZ6NRz1AZ6Zn
 gy7IzeKGgj2+pIeu2VFBtEG4BiGtssgT0gvHm3sdEyHEl7aj+NZpB2GpZuhiydW5CShMZLLkf
 RXEKkkAUR4JDc0uDx0kOVxSZhehU9SB1e/ISKFPsQnqY9kxgqzlqkYUzuzjtaXFYEvz9CkyLu
 sgFJpuVl2Z6nJHudMGBQouxiKfM5bMpqtQJZWT5S+RHnMUeJiGg2CWiAP8P1Zd5eap7ZnomJu
 7Oloah8i5ngUwumFYRej7wEK6gc1EHb8kgBQqBCh6dft5AsYMzPlMH5x11/DCYv7MEZfdHGaG
 L5NCAM2paBxB0A+kWJSWGIqko38d0iBGquCtXSEZu6hxrwN8WCQD4HR+o/2x9tKvGWrJqupLe
 SNJcb0y0nQ+VtknrmCPsPDYDconRuGz/KwJKfqvfLMoYppWpUrNPxfWqQ2jnBGY3bH4Y3blgH
 EOiNm7zkOHnqCercVgiMPUclvD0g4BfVRXTW1q89t7CsCK/B0SQUhOM+EVlnxTKiobGR0o7WD
 5JJ7rnFBfcJb87/MgwLAExiakgILxdOL2iF1SObuG4b90Bzbg5txPBBHRXFfCbfNA9+RY6VFg
 cssbWiO0SaPXWSn6M2go8IrOO4l9DS5ZoUI1qo8+GFoMLQdPn//TDv6gOFs7F/0yBoa2JKCMx
 jZSzZhWzHsuOgHNtMgu2qY/I4TuwkwhxV/DB3+MGZnbiCn903xZI59LZSATXY0b2osITKdGIR
 9NGZqnwFn3cbBFM80cF4/5Uh2532DG2WmcDFznBlh5uBKroTjo8/cnOvy+3ZDpP6xWtgNWjtf
 6hKsWZDH75MGg6SDtlx5JCYbPOJX7Q+mz8zS36VFuyDpQg6ua6+VY3dHqVt0/vtxBhrM69lCt
 f0JH58cv9bDMpN9n89f8ns/LTYe+Cby7wa7q+In+PgOhaEH76dki7XYHnB/bma+X4sjcZeRs6
 lyrE4+049Jqkh1nIL8UqcIiEYVmcuwxUW8eRnH1FyKSs6DzoKfh3QPXeWcM05TGUkuNR21D+x
 L6DkFkPwn29JIlQ/pP3ukhuJO63oeAxMfCGKmr/W5xaAg61XpaBfM7oRv1Pm+uK8bJbZgjlb9
 hWjQDA7rQwF7Bs+BTLMbl3jtmkU7vNdZHMldEpoWftHDs2twPUWRSKxKRcst2F1PGDKQrf0uQ
 YK3MlATElDVKkWf32GU+O8prSa/+YP5Vv6iFjDhO8MBKQuvZZpE/euhDkKB9Rlk+BHfdpDvrI
 tb9ek9RxSQB2MtCZNqfdgH/au9PTb0MkBI5WFgLhQiLCU28PXmcOLyT0jK7yuoewJtR3YBbS+
 JtACC0xf4yV5VGfy12L4i42rP1wJ60TKL4mk6FDDdADdAxAgke+NVRO2fMoNPxfb/idL9kuci
 MGz/uXJ43zP9yGCIQZVEh12wkLgXNbln1PasHr4Q33N0wEkde+Z+6RCAZbOoT0PsJGlv4ev2o
 ysiVmIo+Vmj0diz1WbCVngmUS+WT1KXwCaKm3zOysMU0222ZZI7QyHnfX87AGWqzouajJ8skP
 9+sqLwENsfjmZiIWjqj2AAlXug2ic5DnZ8+v7fRSTDrDaeEt9HUD0kWF0NTrJfxUtODnFFmaT
 BsW3Dw+H80Ie+PbwH/rtRd9ahLMhnFemMM3zOHh0eDSlA7z0hx3nNR22cLdT9x56JC/GEQt8P
 zyg60x4X3SXp8O1qATCkIsSFyWyN4NqWRPKvgYAPPyAcHMOjTu9WHqL0ENeRYhrmqRXM9oaXC
 6rt01VGS3kAf0LS68FZ2+82yG/hNzaNL8NCmKkD8cMDwoUlzPOT8dMuniykyB0lQOjpewEGdT
 J0euYLRjvcyKivTjb0u6roSpc5Jy5jpQPieiF29IhOVBAjq2d57ed1TAvZutPSN+HG8pWeGz0
 jvqqFFo6QKK+mH9K+ssPFx/WRnAemv38lzJKprSkg3VXUDODs1HFvyTwu41Te9mCAlfMpVOsj
 vvhazsQokjsBW0HsU31p4dUEHBVJEo9QIBFyFqZMP8nSYIDBIfIGsfL+dsMhoXYk5+XDK9ijb
 An+o84ngnRkU0iPjB2BzgdsZTP/0uS/N3sAJuiAo+Y1Tk+N1uweaP9WaLfAAMcxVtFNrxXa+u
 MQfIEkmtKkDcTrf3CrXBar1qQaN5gT9ADxq30aBjL40MFSpJBRewgKl2U1bHdG5yYNpX6eyRs
 xaFfZ7eW+rn0HgM4tV1LZTBaniqrIeKg5HDKLnFOlsuDCYzKrqmj+BXEbrIR0c5YGz5AZYX9I
 G8KC8NF5j69EgTWHiN/ADCuG+XpztI8WS/QLpYQOAjUJzzZyaEqQ8CJ+JQmLdFy3cLb5GWLHl
 2hFszqV8j9NtgDwkKK4a18YvgSaDU9hCNKizzMvSdm6VaNWgZtElGyEoze6ZJTdfKRbAa047g
 DnhubuXsKZdFSjQJnRwAd/msC48lueUk/yq1aqgqlyK9x5ItDtlYBApBRW4EVFOEaY65CEy91
 WNNS06V0GHLzSR6ROpegJXIfObPv+nNWq8EWccr3E5eXsy2pky+n86brE/eflsH9cDaX1LsSD
 WJ+1+wHgE7hRQLmwzCTnBZknJiRcRcmPnvZPMzqqgWigrNSL7L/VKJAGO6CwtoI/hzkrsBi+p
 +xSVpF9pUhU79D1ve0h/eO9u6BIv3iR6/ocI1qPltDmP0TDBv3rzDSmARILUXtk4AuIl7wzUN
 hHjbQkDcNn5tBRD6UnIUYd7519Qjl6ZrEi5HhyI3GQnlN/NDRFaO69TTFGGbifTS0w5j9h9rh
 +WNQVmABSw0a/Kivt3GbFkGIVRqZah/NM2zCKG4YWoVuYOx3Hyw4gjL5WUZDsDNz7Vw9pU6vq
 pXYTBR4DIBACq/FkI6DBkcpMrIYYNDBWLAAd35AccT04iLbNdK2vkMNT3tIGvsb0tAeFydQ4X
 Onv2Rq0LaGQa9sF+iZE3QO0AmAFfRzpdIG4mHt0H7icxsbNlnmf8oA7owS6OdEXzMa7H/cKO+
 FinVzcfpBOZDdFJxLnLIyTHJNwY1CcXJMs1J/YABGyEFpsOC7CVMTkgY9vxza65kTMBxNuaib
 HxsqbVsViePvSLw5J8x/tPKjwKazszll6L0Gp3ch6dklQARgzNFutReUDw8sxH0Efi0Oyl8D2
 wV4jjbOJ8L767mhRqxZwJJd1dX4f5iRrwsUBNm1aKCIQU7empDrAOqXYr/d6XrZ6/SOP5i8Qe
 BV+v5vFG0+q/gxJ+j2gBrr8oVxKGgNZ17SLeRNYrLe1pb9Ij8Y2t+RAeAGIV/LXFqQNYj5CLW
 szoXDUT93fOmZhvgATfoz1Zn/YGeoJAk/ApBoJmva+QcZlvpWoTNuV/W7ytdgBjXxylfglbOn
 gfIXpDrVHBWx/eJfCLC6ytsaG4wp9Xk7rAicCF8odP3MUsEwWouitI4ok4hPiRyq3Zb5rXtrW
 lySWAJTA6GM6jBfpe9ger6UtxAO7BkoiEDT1/sUCH/mIwKCdXhCPUxz+j9NvDhwr1KmUmOyJs
 WpPUKiXNEDeffhSP5xha16iB6NUy9zh+gbvlO+mJOVaRUKCZKJ5RH+vRpfC1GJhBHLcKYk/BO
 lfuUMxv3Mvr2JBYFNQE1pQAXOjP5gDp5sj8nteuvyfI0aHZDeLOPTflFq3rR5fDqosV7/QeT8
 DIpcqqZT74mztY2crXYixvly2FVzcQ1SlGkh8/1cAlmi0HBujn0ibL7TGboLu5iE24tyP0FTG
 h8806zYaY9egy9jaRS2Uwi5bxmZ9GIK4A1creRnV4Nwc+k7aGWf9TiMFsK4snkMJA0QiWBD+r
 0+BJ0fUx2UQWAhdyeBmTeaKPYzCA2bsQ0ODIpKzdDFI0m+vxWw14D2HacoXCe1UksKmfy9vv5
 HsO7AMoCF+h2VglcxrgAvox5wh69itE+eDXDrJRbKjD1CjYU/iAjC/8W4WsqKkXoVNrFXVPV8
 dm8pt+fZdz9tIsFMIDbmyv0eFVXay2cQCbYlmleZqYxh/YayaHbCDjhlJQhqF1qMmaS0d7vKX
 f/2ERJB1n+UJFjcIjbKfkMWGHxB0XAzn0OEKPuwVcVvG0NgF8YPFb/lJujgE4xNV9bLf/1+bI
 2iYeos7iNidNYFHAfYXVWXM6YXXTAe9FAtG2zOUN0soBqJLhJRjbFhEU1rdg2vX/P+OFpos6I
 Z6yP+PU0LE2hK3a1v+yVESiXYYEkf1CYROMoYzVMldXIgnAqX0folNuzcCLJINwU4Ro1EK8JU
 o9PVScrs7c0DT9tc9X+RcB9WyicXVjVlfD0RflVpU/Vdr0RAxJJ2p+i+iuM2XUQFGpU7gDI37
 3oSwwPj5nyLORhetAaa6i1seENAoszjsoG6vxylIV6+XwG8WZBzQ9qfv/x2zifysKycmluRrR
 7puSbv9Ace6p+NSqA+L2fJuvf29eUKSlAMGalaKYpMohpeoYT2HJwSv/caaUVr+Tlp0HSuqUf
 REwM9jxmymqKzceQxeVo4oWKwC9rZMz5tH8ug4rfrzG+4C8k6hj4R5WgYCZahuX6qRg9v8J8C
 LTQ6LvHgTSJZmMv6fpAi4x/Ah8LRIGz65fjRkOdOEi5a5daC8tzkcicKf3M9eQ1+aCd6R+Bl3
 MeWsRKAGhnMNI3nOHd9uf/8LIUSzDW/yAkX+Ixe8L3V4FknVT0ZXttj4/J0c/Np9OtmEraNuz
 qrPkx1rWDcI+nTIVB4je+5ClnURA7uPxbWkoCl0MrZFUXjhc4SuYHKx+L04aKJ5GvxJQxXofS
 +cKtuNKuwRbX3riV/r0OJud2KflEm+Tt6g/zWIr9LfbIyiVAPxz
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3835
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/Fo4TLDStC3TwbXnpi99xcQ>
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
patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D con=
tains at least
75 function calls (in 35 source files) where the return value was not imme=
diately
stored in a variable according to a single selected identifier?

@display5@
expression var;
statement is, es;
@@
(if (request_resource(...)) is else es
|if (request_resource(...) < 0) is else es
|var =3D request_resource(...)
|
*if (request_resource(...) =3D=3D 0) is
|
*request_resource(...)
)


Can any coccicheck script variations become more helpful for similar use c=
ases?

Regards,
Markus
