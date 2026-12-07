Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626430;
	b=Qx202tJUyxNVsVm4OdjiXC1M36moIVpGnjt74YGqXKfxyxMqC1cs2ug04FnMmE8xg6Rj
	 KRwSP9CUghiyY07X1MLoOC6SdUoarsssYJXtj2PQJd33uox1Go1BEeCEfkiE9fA+VCeTt
	 OiXcHvMY3OfykOMJfamlTC64IY5NO3ab+Ny7rbOiCpN6MEqDVjJiphkdfEd3K59Qggipk
	 a7Slz2AHttvqI4j5dwEPa+HSYAG6DM3QCRoi9idgpn5+Y6v5vtDrXSAoT12a8RSyMI/nE
	 ZzvUPCQ9jp1WoFicjwxdu4tq3MfqeIcHScl5DDzFqe/HW24e3kfwMneBnoRVDv/yenw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/m5Re5irLZWHndoNooTfZzbWNf7yGY8xC05h3WsvDf0=;
	b=Z8GoMAK+6RS9/sAQzeBzrDa15+nxXyq9YVkXFKD6giV77Ka4tmlXLaJM2NWaXK2rXdWV
	 YBDa39YceONm8jklYgUhEpWF8Z4RZUJNvG1Kaf4oUrsqM46ilU/GgYN38d+LgBFEEEkHX
	 mKB7+NEX7q+6poviGRAv5Om+HYM6sPkvkTSUdky/C/z1Jvg5wsWiWUXd1NnMcdDVtb7CZ
	 Gc+WJGJSQ8kiXUjKULjqfiegKUThYGgg+nVDWi3VQMAc061tga/mMeZqzFTJAJz/6lICH
	 it0XzEUn/VmfbemTboz6UdMLcsVngH2IFWrhICKuc+Hw81bU7m/LlcPWgi6VzjQrFRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=INTyq6DA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6873A606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 06:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6873A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=INTyq6DA
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so23855215e9.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 22:53:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796626429; cv=none;
        d=google.com; s=arc-20260327;
        b=GbaYzSh6XOdmhTz9V13iTS6+t3vyZIxV8xM6iu5mm4qHzddl98rpKh9KWq+0UVoxWP
         FF356XphL42iopWK41K6RrB+wt0uT4aLxvBHjN/3OUq0d0u3dYCDoikMyg4G+mEgKPip
         S41pgzLtyBr5fPFk5vVQBgWtjkNVmOpXNAw0eB0w3pq5qc4bBQ6v536x4fdBrWo2Bh0m
         2wiINgzLjIYRG8DZj0OIQZv259T6wXos56LZLVwuS5/RfvtPG8lpZ9MCQfr10o8sMXYn
         o0U0nUyJRi8xPdWdzliok5mQQ59HN3LZi5zd9ky3DGM9ZBVKKz9zATnwZ4uYeSDTZwXP
         x72A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/m5Re5irLZWHndoNooTfZzbWNf7yGY8xC05h3WsvDf0=;
        fh=RhFuKwp73/x8KksFPnzjZEYxDQ9t3rFtnoJ8q5GIsWE=;
        b=NTxHC3IIIwqR3onjhcu7+Lmn8DiJ8Wcx4Ktml4SmhkUB7sR7XObAorWznI2xCLoyqc
         e8+k8IcAnDtM5BlBOjzS2AunaxMihkjVjs68+lwpArn1nbAV/LjGF/84lUdvRLItUYub
         YGNLbpaM/qhksSsk0m60xCzv28cECiuIoaO9xBd94SIp1vkMwqajMGkM1+8R+lsxNdt6
         Ojky2D96p/U29/zadq3bQ49wMADQfunV7vDj2exGmGt2xNq0Giwc689NwDk+IBFXRi2m
         gZ5J/tGmVQ0dcQkUz5YFOOsWb18gVxjApXeiGZTXIRGThvhU1wuTFWSoicKJwrCMnG+V
         tVXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796626429; x=1797231229; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/m5Re5irLZWHndoNooTfZzbWNf7yGY8xC05h3WsvDf0=;
        b=INTyq6DA9wrBGU6Zyg+JERbJZLmPDYNFiA0PSz3A374n/hKE0SnSgjyKI0zZ1i1mRZ
         zkAm9CeVD6JWSsJxGrtHlSj9Qfk6FBp2m4X2E82EMbXjWh6UbiXnq+pwba/vjpJnCWEO
         I2rsIVK1mKNXUUqXAlVXAKm4ZAdHM217PRToYb7jMbCUWU3b4aYL5GlwW+ros6d02oh8
         3vMd0ByBUqu6kgXS4XP4AF8pBMTwtc/F/wdsLeYLHU/S9nAVBLtlZtIAr7wrAXuyXteG
         fDxJp2ipJ70MbcxqHMOUgMdpH/NQtjYRNItRNBEp9VeXMyH0Nu+Jz2ydy7ImHHNhLDcP
         MaQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626429; x=1797231229;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/m5Re5irLZWHndoNooTfZzbWNf7yGY8xC05h3WsvDf0=;
        b=mIZDRHm8N0t6/l4EJTT8i26Yac7BQNoUd5aYXzMr/oLkeoisU+9+GWGxbyooXVi8xC
         8C547EMNHOA5lHzZXJoxh1yA9JF2IJtb/zfwVHsBXqFglJzLeUOXgHsXI5kxwY3SqbN5
         K8evIaTpecniBCm9grAdjtYxbChq+vkLPUKm4Aj487MYtZxQhwZD2F9RX3bZIEaVzr6r
         EUclFNWo7tPsznu/JCuWm+t+4mQ4NCOmVkftEaVgvEZLKGNpSLYy3mgWljL8eZJGcEDH
         CvlQn6Bm+Zh2Ud0jbTI2z0SdWKRM8p2t1485Qzrb2gBxT0HokytzaL+drWqfeoDOyfh9
         LAGQ==
X-Gm-Message-State: APuU4Z+d/quZCeXxhh/vvRFrQU37+5ndDvwhKut4PmWJPsZUgc1knac/
	D/MOb1K5Vxh3REPpVAodUN4jfVDw6OUa5X5KZuHEd8tbKOTwovSy3j6MosEQTuaDL7z/Lq3dkuS
	MiWjJBnvU2tgp3EvtjLWwkRGYqztuEry86lUabfLcFtP3qIa4AbKdH3I=
X-Gm-Gg: AZFdTZcW6lFOfRWAYRcWYI3C/eNyGXrkBN92R+PG8ad2nVUOgsCgvDPJdiHdCTc0WN8
	f0ASwQOGZU7rRFx/ckaYWt4YttqsBHgLPLyL2+18mObtQLuxYiaZHXjj9h82Aps7uzZWHusoHR4
	Hs7jkYb9l/RwB56qGP8KQJwzrZCa0WlW71/Ah4y/hJkJJduyBszk8TijPJUm13WaHxqq88AXAKv
	jOXem5oLHxcdZNyBIHSju4Fl7kBzvbFahmI45k29QV+ZBRfzPVlnPx6V++PJ0hq/s7+WhAiof0N
	DA7t76yElPyXSKNXjhD1uS+obFSeFzVKzMG6NXsYgHtCNN36bgqr8Ko41YqFqrkFzbcxvGk9jfn
	m6/hywMkjxeVM9qE4xHnZ/yJGOR/82SiBgVruBdssXADF7bOlKzjJNV6BDvmOA2MkS820+lk51f
	kRKDRtI9a6Xo8rVRsBuqArAOiHhCCCNh7viw==
X-Received: by 2002:a05:600c:3b90:b0:4a1:d459:db4b with SMTP id
 5b1f17b1804b1-4bbeb8ef5d4mr177269525e9.24.1796626428868; Sun, 06 Dec 2026
 22:53:48 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
In-Reply-To: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Mon, 7 Dec 2026 07:53:42 +0100
X-Gm-Features: Aa3M54rAoGQ7FlSgRPAMuCyb2QpapgOWaVINOKmgS35qv_nwwxFcOzVrmdBqAZs
Message-ID: <CAPjX3Fc76QxbcOhf-P33Zr0fcQCyYE8Yh_LAoxbf1Mnxt3Brcw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: verity: skip next leaf search if we have no more
 key bytes to read
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:46, <fdmanana@kernel.org> wrote:
> From: Filipe Manana <fdmanana@suse.com>
>
> In read_key_bytes(), once the remaining length gets down to 0, we are
> still incrementing the leaf slot and visiting the next leaf, just to
> break out of the loop after since "len" is now 0. Break out of the loop
> when there are no more bytes to read and avoid visiting the next leaf.
>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Daniel Vacek <neelx@suse.com>

Thanks

> ---
>  fs/btrfs/verity.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index 8bd9f141f2f6..36e74b71334e 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -404,6 +404,9 @@ static int read_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>                 len -= copy_bytes;
>                 copied += copy_bytes;
>
> +               if (len == 0)
> +                       break;
> +
>                 path->slots[0]++;
>                 if (path->slots[0] >= btrfs_header_nritems(path->nodes[0])) {
>                         /*
> --
> 2.53.0
>
>
