Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873695;
	b=HxQzbfJRUCxs5gfHxCXtcZPtfO7t8v7XkLfVrw+TwEzN9nuLJQfdw/zvPH49S/0SK3ye
	 8y2i0lAxt3T14fpEtNnzy2hsdUeFZJ7t4kTpbbrDtn4edBk2VgN1s2M4tmzeXV8OLmydE
	 gw1BOolHr63MeASObFcQ6vCPmBhMz4HtqVU/JA7YmRpfY2S/mg7+iJPWOWikeyrmbBPum
	 qdLYAoYFGEnkXG2EPoiSxfJkw7UIxVo4tWJgi7RJQLlVN5xKps51ddJ/NFxHSr/9DkaU2
	 D89wNySPaX/wh/jp2POzfexicLnbh7874uefCNqpQ4ttaxgRyINFzk6azIz3GZhkGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=G5VwVlPzN2/an9mow+NnUxNt5fNaBYbLt99xqBFjqsM=;
	b=Lji/fu/4/mujiseee2r95SYbYwcA3xKX9H4JgbmAhQ7+sr/hxb8WeNUvaqafhNfWRdT4
	 vLDu1F62sEgAjc1WfBZB9pvoBet2fPZiUx5E2Z1stCu13v/h1uGz9BHLDU0rld6vlUOqU
	 ZhxOCOiXCZC+o6CViWupY5uYRlh1Y1D/JuX9DOqoiT8po9B7I2UAXNsdJy8BV/+WI7tB8
	 IR2TQFhtO/5Bc0kqR6C6fdPXyhDpCa28v3B6AXJkmIAFF4G+sH0NZ+Yd+fF7XQZ+D1Psg
	 x6fr6hcSCuapQo20fMXA11Ec5o4r/wyRgdYl1+ZA5nhyrDlwqcuq+M973uNE+0tSruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=iqNqI6s4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BWcxVRe/";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD89C606EB2E
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 17:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD89C606EB2E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=iqNqI6s4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BWcxVRe/
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id 11094EC0488
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:21:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 21 Dec 2026 12:21:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797873694; x=1797960094; bh=G5VwVlPzN2
	/an9mow+NnUxNt5fNaBYbLt99xqBFjqsM=; b=iqNqI6s4bmxJ0TsZNsTuiugrDj
	8WH6oHx+jjdVb3KkLu3nC9XNWtkMB/KDXTPYKEP/ULeHe6O9S8btiNqTNpkx2tcL
	uV3fYT2pbbnwIHc/9yfzWhKAy0ueA+eVbGP9A8ctVXc+sB1UsCWhwaIfTf3pAkL+
	2iqr7qsFwXBshK5HbxPMW/jOsZ1voug73vCP2BSTmLoc1Dd6v/inW5dU4me1gNwq
	RqYZ8HX26juvVFO77p3kaAFKPqumK9MmcNoxnlx5mGVnRTJehmZ2zEWikmNfPXxh
	QiOoy6HRfpeUDsaXmuNV7IQvjfAZKy8NLFjnlolrHU97FHd9sjEINvwPPBAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797873694; x=1797960094; bh=G5VwVlPzN2/an9mow+NnUxNt5fNaBYbLt99
	xqBFjqsM=; b=BWcxVRe/rnAPJ/2cEhF7Qk2NHyayLJn5dcuNu7k2F13TCe/mL/t
	mLHMdvChl7mIbpO2cblw5orzI8fOL1lqWJPc0PMjV0P+WLTILadYjVmz2knGhsuu
	H7+8Oa2ukZdeAtrT04attKxf8K7cGxyWR7jZodugy6oHahds1EWK3WGUr1OmNbql
	U0o4NPd5kMlLtgYDSvvL9RMqqOqn2KVaETsMqfgT5X8Fcc1z2aU4xm9oo3Zv/sz8
	UZryGUJxDLZ3DUSX7sLUAtYKSt7nfmkZsT8KoQA16UVR/It9a7n139zv/My+mS1J
	2/brHIeQZ7PovkuR6Vylrk1gYXCnKhU65qQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797873694; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:FGZSfc3hfz/1SbSyBS/TwDKN20VGVJ3HrYEnyc3XtAP4YNs
	4FUQNBrELJjb2XcqKVYFhB94QpSVozfF8lF5tPXjONOUiB4Mo9Gyr4vUpcNSPNWw
	UdkIlTfkyfIVmd8/BN7bxzVWauqP9cxNWiPpLoGc/9FkJp1LCrcdskltJ/B8G2We
	R4uH//rpIxIltQxAUdAAJYAyvzl3tqDi+kIyCs+X9nrK31cat34vZJbHjlSsuDZo
	G9iOArmh3HqAl99/VE7jikYAI3XwDDj2+PHeyVVtBNeOO9+cW9Io0lcDQDFN1oyr
	tW3zVOnTzjGihmqVyKeiZTfCQOKthZ/xnd7WnyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7k4HgNfSq5EIN3dLOWTAvHOpTw5W4VLSQMDy0cMOC5M=:HoZxbl7VjIRXpzLV8hEWQ6QVXLewXmdOB9BRcBJWmtI=;
X-ME-Sender: <xms:HWApa6yosH9gT0fuihIaAKdnz-rqifLFRIpcLzOkmrLqDk1LXaoLqw>
    <xme:HWApa8T45ZTSv08nLVaKY-xC53QSKKp1-vkoY3u4lhqv0KouQRp2i_GdrB_JKv25x
    dum9vdRV32RBfJwMcmJyrI2o-2NPLhat-k-wigsbeBt4RuVGaUtQhnT>
X-ME-Received: <xmr:HWApa5_5Y4SE8jZObUDum2OCbBzFK4U2sydc5-s5pYsYeR6DlInZq4lq>
X-ME-Proxy-Cause: dmFkZTFpsfO6VFOvwkRwlvQt9Cv8lQ2+NOuttOCWG3fK2MJdGbb6pbgqNkl832FfVrq2I0
    1keP4x1WFacAZbZQMhy9iYxSw5ZwD8ZEF+Db+nIAPHzX5FTCgAdDCd1HM3/O0AtVFbi8SF
    yO7GvEYjsE7ss8jWtCVVFOMuScp6/j1znDiPsn+9WZ2okr0hmr5YUekdNQEH7rrhCz7pBH
    OLrC6oGOxTHlhBJ+Nfjr/Db1R2ItHPYq0qCaAvAMkFxqYf0h5B0QaTbk8x5lGKw5C8sa0M
    u9Cbb3Du2iNIgb9PBUaMv8oWasMrFid/OOFhWwSCP/yqoGP2i6GspCfkeKi6fL5bWdZVJI
    zLrRSHtOmGRrK9jZ2fOhQVV78oTh4R1KQyhob5Vqe9pGUIyhnSqjU7c2AvxIHgNvriCLsj
    7t+Gh8WJLrK0DDHrDWULkPsCqXpjtLjIrgjbH2VPOd+9oa8fJrsrOBHHG2EVu743I//Y87
    Q2rafC/shIv0e+Vgs8EyNPx/C6+bjeQUjccm4jplnI9zlO012PwZ8WBfN/D72WI2hCTY/a
    WIHVZXBNFKVTOBTAJZlJSdYnDQQrMZkYw/37teJ2lCl3CknpHMBW9tA0FXTQXA4s78caHE
    BHKW+RXLhYP9eTb9lFdJVF89XBkeYVe7QAqh/bA8QwlO6vUq7J6vbShNyjYw
X-ME-Proxy: <xmx:HWApa7prRFll5yhl_cz98gMl0O3GDhAGKd4I3jn5WQSrrsyYRh80HQ>
    <xmx:HWApa-l3KQA0jT_09MaMZ3w8Fxkpi78IPXYTtDgsTpQpPgfH8isT8w>
    <xmx:HWApa6JPx4mL4Ly1ax5eWAwywmQZw1Fv9_Nq-myqEzpEkUbvoeFciQ>
    <xmx:HWApa7wmVXxNKcncDk_o0nbsz17hJFsjIQplGY9jAR99Kf4an567SA>
    <xmx:HmApa6-2BiGK3u2yRiGdzMGtSOnpHFG6mxFDD9bGTRzIpL6Y3E-WU4-g>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:21:33 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: dev-replace: fix the incorrect error message
In-Reply-To: <de11a9bb87ed721f2832b7d6bc73cb9a1dae24d5.1797749184.git.wqu@suse.com>
References: <de11a9bb87ed721f2832b7d6bc73cb9a1dae24d5.1797749184.git.wqu@suse.com>
Date: Mon, 21 Dec 2026 09:22:02 -0800
Message-ID: <8733rqy2f9.fsf@bur.io>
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

> The error message for a failed dev-replace is:
>
>  "btrfs_scrub_dev(%s, %llu, %s) failed %d"
>
> Which is not showing if this is dev-replace or a regular scrub, and not
> consistent with the finished or canceled dev-replace messages:
>
>  "dev_replace from %s (devid %llu) to %s finished"
>  "dev_replace from %s (devid %llu) to %s canceled"
>
> To reduce confusion, change the error message to be more consistent with
> the remaining two.
>
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> v1:
> - Split out from a previous patchset
>   It was the first patch in "v6: btrfs: dev-replace: replace_task related cleanup"
>
>   This patch is pretty simple and small, passed Sashiko review,
>   shouldn't be delayed by other patches in that series.
> ---
>  fs/btrfs/dev-replace.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index 8516227c01fe..5d20a98f2446 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -962,7 +962,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
>  	} else {
>  		if (scrub_ret != -ECANCELED)
>  			btrfs_err(fs_info,
> -				 "btrfs_scrub_dev(%s, %llu, %s) failed %d",
> +				 "dev_replace from %s (devid %llu) to %s failed %d",
>  				 btrfs_dev_name(src_device),
>  				 src_device->devid,
>  				 btrfs_dev_name(tgt_device), scrub_ret);
> -- 
> 2.56.1
