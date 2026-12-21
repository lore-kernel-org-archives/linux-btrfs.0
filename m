Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875429;
	b=4tBnxEyPl4SBa98Fp2KnZVQt08LxxqfS9e1kva+aJF3tpSvjpkLutd7qyab9G9a24s1F
	 l7jJC8n8T/PT1qEm4x8LeFeyvnf+Zu8oXTghhW03fAJHcEjz7eCRmOELq3GKOLPFhu+tL
	 2LxN8m/sq5Uxm8nYdcLhwvNe1Hvlia+whKtvDCNIPExtdQy8lPbejbfulpd9PnKr2zcKq
	 XjDN76lOw/DgUpnnVRO7V1O57YT4ClNRP+LfkidaDCY1UXh0pasHIP/U3AtWLpZXHFM6G
	 5nlIUR0Mp8K4cpZTWwpQE9+qPJTHZvlKVbQ1o64OqBeLjvGRjhdWBuSdS9IHn/qcdVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875429;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=C4VzTbXow5c5SKQQi7JAE/vxF4FcuXZFbiKaPnA1FEE=;
	b=EXVDf/29Uy2Zg0Y8vZ0NIv/ZPX517zoyYW1sOWXvvVWvtJC2PdkAlopFVB1yGSHzNYMt
	 PxlRYAsoITAqnm3izfG1rRvnKwU5kbiQ8nu1eCa3Bvr4kdV01ig84eoo6tidKit5nLXhl
	 lFACdQkz+d69Yh3Jqj2bHvKCIGUU5+XTtfvuXSgAq3ZHCpJolHZrmka7wBCiQdF9sDEIP
	 Y7tjQyHQqe4+QP310brrH6uAm57m1Vm8XIk5PDk/933We2gKLN5zbTBExfR/UrR26Vw3t
	 u4IX4IEL9nRP4mPIhQv5evoHEpetd1idX8iCibSw49SRkNhkT8zj9LefhO4kV7bkfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=MgKjAeWl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fe4M4CZt;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D14460DAA2D
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 17:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D14460DAA2D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=MgKjAeWl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fe4M4CZt
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 7CBE5EC0974
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:50:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 12:50:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797875428; x=1797961828; bh=C4VzTbXow5
	c5SKQQi7JAE/vxF4FcuXZFbiKaPnA1FEE=; b=MgKjAeWldgGoFjosI+6MQAO4ih
	udgLeXuLC9Byhp8WralmvtJFcqmLo22YvvKgulKDUjew+CGXOUB8A6cAj8o3OGoj
	7jr5QUbVlqXFNmppX3wTQGfAsT60Rw8JJ6QglZ3jY4YHNj7Nlg4ZVc6YiDZTnxz0
	ug1LlQhtmZ+99UIJhDxtol/vx5mtgVbjqWu8abA1JyXIxJhzCgF01Ly9g2EVm5Vq
	qqaSb3JhKGOBWfVvNLjDZxjvC3dM06SgITimWh9kkiyP+AHJqo2Q2ilPBDx/+Ix0
	W3Qvb7oOGfW8TvuAd2MtLwfqaqw6sUHMioBhR24UzPEiP1X87VHJB5NIEfvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797875428; x=1797961828; bh=C4VzTbXow5c5SKQQi7JAE/vxF4FcuXZFbiK
	aPnA1FEE=; b=Fe4M4CZtZLSguuy25/PUKVwdXvb2ZqP3g03xkWonsA5cV4a+pnm
	XNXqFQN/EmisfQHx+2sa97j5ccYACLazvXWnHuLAmKTPlHcW/ljXi45zrUv5NtSL
	E6gBbtf2wx0wZ5vXCNGT/5o5ltpjQ2kqL7ibtBRe3UT10/OeNIQ3zUkgWQIebDi3
	PqE4ZTNrlp0nhfu4SJHtMM99dPyhBkKUHtF6yFMvrx964YnL7mQ83HQyQCqRIZWM
	q3uLowgrFp6n1cskEH2HaOqabBz5bn19wafYN9PON2egfENXW4Yl4eZLITVurFcz
	HQLU96Fwdw7zEwaK5y+S7cnzNMobC41q06A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797875428; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:XgDeE1XKpSKKRqZJJj5ub4Msm3Ews8jA/sOGBBoz8OMXlq6
	kaNFrsCtfARB3MsqpCtrSh5SiGftbyRa2LWDoCbv4htNgGLREN3Wwqb7aa/YX9DW
	xgGNLuYn84EPJNHPwPr3bW9/g6UOLl0LhBKlJPfcO/+usXj539BOtfF7fpLr8jhF
	SoMoGHNJK0y74yvbh0DX42rCfBmKnin+92MYKyEr/CJ2VygDkxnPIs7OP2cuYuc1
	BGDx5FkvZsMNf6FIYyBHwugKpX/SCkTtgxoE9hIO1EayF5cuOiZrb8sYB3UBNuJy
	/khk1G0GHj30yTJPf0gjyQFvRZp7F8/n1a/O63w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vt60T7Jn0ZmzFt4D/SNoreM7AVS1VYNM5/DfbVfFyOM=:X1UC7VnPnYd2llkRS9uKQFh60X6W+WRROObiAUrSRXI=;
X-ME-Sender: <xms:5GYpa_XHTHMGIQN3vPmjo-dNTok5MlO_89S4qGGnHqgbcYkrTe-8Eg>
    <xme:5GYpa9ngxremldXxjmbPRpQZhLa6rBSQoqglRkgwXewQTxq9dtEIJfF52hSTEzGXY
    2d2CsJ0G1v0EQ0Y4z1CdVkj8wVCrhNUzmfrpbVNYHAYbq46_G3S>
X-ME-Received: <xmr:5GYpa5CoBZgW1KUbbJ8VvMwcgdG_pMOWAvg9l6TzwhQSgD7WqYvmeg3g>
X-ME-Proxy-Cause: dmFkZTF/fCleaUU2RwPyRA3XW+FYhupzYLNbI1YQVSe8MJgyMbqgIPBPb4nfxUd//7OnDp
    AicAYslRi7dV5trZxvhDm5BIn5AkiEXrufoAT3d6yIPpxwPQU0yupEHipm92l5PEfr3OSf
    mEz5U4EapBkNcdm/sJV14CX9HsZTFTsUj53DF0oJtx303+gI5v5Wwkjbc3lqqd6+GFKRG3
    ZhWfikFstAjSD0nEDy5cI9orfnrlgkoe24AfAm8ER24IXRYBxvX6l6yLHbigmj/4fFRn5n
    BFCCdfVnnEQtHtsexc8YUKNuVexfG/QwLx7/B08r1WFm1usLgqie6ulN8zhmLalmwFTgJs
    pGduQ/Rl1eMtfRV5z8hi/utQyDe94JWjKliHFBGYGuayLWKBGGgAVs6OxE3Xy4vME/gJQC
    o7BQc+sqxoSW0p+p13KpYF7Ei0rdaTqju2hp9AKlSbhD6W7sWDxpGlULsjKFZ33Akgjvyn
    pwCB2+ox1wPwF62L3+7+EZ3aZ8ktPp5WBxRK6pzg7Esn+tMek/dYfXkGkh01TMo9Jd2cfc
    sT9uoPHdKwPRN0Vr36uDge9iP5PXDULD7W5wnYZua4R/zcNW9tPawcf43LujbmQ80ndOaZ
    LVWx3nr9oRBWvXAhdB1FL8a0TxwCID8q+h+q0Z7QVElz5CcZ9uxy5RhtgW3A
X-ME-Proxy: <xmx:5GYpa1dudDyi4ehG9D98T3s5kAhGJd2TV8Z-RsDQDYSWFyieWge3zA>
    <xmx:5GYpa8Kir2xlXckOyVjyXQNYu8vKCpNNK14OJYT9ukUiqjh-WMvTlg>
    <xmx:5GYpaweEcvf1k4u3v4dzZEGiB7ekac2dqynICSPdl40Vy8MrLdLTzw>
    <xmx:5GYpa70zaeKSdPePc3QlCaLGdCCbdRfDNA7tBPVo1rc1Aa0CpmzTxA>
    <xmx:5GYpawAZliGTpo4AaF7D2fofASy-Qkgmripy-aWQQixeD3z8Uro3RWm->
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:50:28 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 0/2] btrfs-progs: check: detect and repair special
 files' size and nbytes
In-Reply-To: <cover.1797548657.git.wqu@suse.com>
References: <cover.1797548657.git.wqu@suse.com>
Date: Mon, 21 Dec 2026 09:50:57 -0800
Message-ID: <87v74mwmim.fsf@bur.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Qu Wenruo <wqu@suse.com> writes:

> Inspired by the tree-checker patch, now add detect and repair ability
> for both btrfs-check modes, and a new test case for it.
>
> Unlike the kernel tree-checker, which has to add an exception for log
> tree, in progs we can address both size and nbytes.
>
Reviewed-by: Boris Burkov <boris@bur.io>
>
> Qu Wenruo (2):
>   btrfs-progs: check: add detect and repair for special files
>   btrfs-progs: tests: add check case for special files with non-zero
>     size/nbytes
>
>  check/common.h                                |   6 ++++
>  check/main.c                                  |   9 +++++-
>  check/mode-lowmem.c                           |  26 ++++++++++++++++--
>  .../.lowmem_repairable                        |   0
>  .../default.img.xz                            | Bin 0 -> 1948 bytes
>  5 files changed, 38 insertions(+), 3 deletions(-)
>  create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/.lowmem_repairable
>  create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/default.img.xz
>
> --
> 2.56.1
