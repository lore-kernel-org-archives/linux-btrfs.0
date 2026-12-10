Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924634;
	b=Qw0AimeVLm1DTeE6utrtz7KgCOpA6PUYzuH70g+u1znJcI0tV5H0daa3Q5XzEZ94M4YG
	 yQNHrlC2tphvJHZInArZqmg5xCsC0JtlcktwicHd36TVIKzYpeHVaHY1vmMVKzFWEtV5b
	 DqG0X8Htkk9I/Q0lVUcbVFy3I8gHmyg9BEkhpkHIGbavxt5WFQ6ROzxvl9+4fx0APt9cy
	 C8siQ8Gw7ftBsGR73RZwORGVvYf85I7Gp3Tk5gvbtkDGi/XGA4WKhs21zeV0Th2LGwCEL
	 TwYS2BmG9H6PuCkU4yhe5GJWCc5MMK63YAlrsTldYYXVKnRiGptOO5xcdIfPq2rtdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924634;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=conJT9GuRVeBV4uxqBfp5E77Rq0yx+yLM+LG9rKdpfI=;
	b=YZ8CgmYb4v9RMq3S7Y9ys9mCxAvMmJqe0vNoei0RncQTvm+qxuAuGDPhI8XNBUVUsnen
	 MycXk7t6MHjTRTbEYYUfyZaUyKbfrQGMgnjFZ8lcZciCKHmiqNr+nO8Nb+LdU4tfjIY1g
	 bgEQLubh4hENWO2v+5nXZhkcraB9pOwhTJXoYoynsaF6Vmal6y1g3UotRadM/Z01+N8PM
	 +wSeTHwHHrXNEOeVlNLBfb59NGJV8ZtHDxUkJCW4eUQKvfM36f/2u5dllWk64s14chT7Y
	 gjqeBVgC7LiAtc6dKUV6iL3BjKOSi0Y4olzetqXKpe2gMPqZ875JATcWieNFg8umscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oLR/yMMo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABCB606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLR/yMMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A251F00A04
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924634;
	bh=conJT9GuRVeBV4uxqBfp5E77Rq0yx+yLM+LG9rKdpfI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oLR/yMMo4MeW6RfYDFEPno4EGxNTe6uKXDx1af33Jg9z2skkkTwhYO1ejCB48aus+
	 phHwI8SaGbWAT8DvP1aTO1Mo5IxdnszSK6Uu2e9TOwXySwurylfg+7bIOPrE+OOshq
	 B4eSyYTExy15P5i6NdG5S9vCBWyHVFV1WJWmAQNO7xsqZjbOnTZv4eKv0H39WfJJP/
	 HHda5lgES9Fg+KJE3214dRRQNiFui5gDTChPY7xqrJJj4uN/o2vRudnqofF2rJXmI7
	 imtTrvR9/hRv22a4UDnmd+UhSEVs7mhkcPFZpUSlaJchdqYNE0kRN+QJdpHmh38wD3
	 QIBy4JNSZhChg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1537274e87.0
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 09:43:54 -0800 (PST)
X-Gm-Message-State: AB4q+uF1e5rsko06f36T37uM4H/8l121fcUReq1GVutGJ+uqtvj4Dw+C
	mBWHIvWRL4qmgQPQX7+UD3ULp3+f/GZQTeP+gsJH2PQnofGfgU6m8BSiH3rpZIdNgy1abur/leT
	v2/eSx8OzfQQCITjV6y8wB1elkzOlLuQ=
X-Received: by 2002:a05:6512:baa:b0:5c3:a441:2ebc with SMTP id
 2adb3069b0e04-5c3b4c19e3fmr1591639e87.25.1796924632748; Thu, 10 Dec 2026
 09:43:52 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796883795.git.wqu@suse.com> <dd2443eb5bc88450704abee179aa03964a8bd719.1796883795.git.wqu@suse.com>
In-Reply-To: <dd2443eb5bc88450704abee179aa03964a8bd719.1796883795.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 10 Dec 2026 17:43:14 +0000
X-Gmail-Original-Message-ID: <CAL3q7H65Z36FtdV5cngn3NP=D-_K2Pvi1fD6u1u6Jf+gExPJOw@mail.gmail.com>
X-Gm-Features: Aa3M54oKbtpcbkbtyDoSolFbE7lnPfrX0mXC6tLwiqYz1lAM24OeqOQd6Muc8Qg
Message-ID: <CAL3q7H65Z36FtdV5cngn3NP=D-_K2Pvi1fD6u1u6Jf+gExPJOw@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] btrfs: refresh space info after undoing a failed
 device shrink
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:27=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> When btrfs_shrink_device() shrinks the in-memory size of a device, it
> calls btrfs_update_per_profile_avail() so that the per-profile available
> space reflects the smaller device.
>
> But if the shrink fails (e.g. -ENOSPC when relocating chunks), the undo
> path only restores the device total_bytes, fs_devices->total_rw_bytes and
> fs_info->free_chunk_space, leaving the per-profile available space
> calculated from the shrunk device until the next update.
>
> Furthermore, a chunk allocation hitting the shrunk device during the
> relocation can set space_info->full.  The old device size is restored,
> so the unallocated space is back, but the flag keeps btrfs_chunk_alloc()
> failing with -ENOSPC until something else clears it.
>
> Update the per-profile available space and clear the full flag (as
> btrfs_grow_device() does) in the undo path too.
>
> Fixes: c84053d9f7f7 ("btrfs: update per-profile available estimation")
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.

> ---
>  fs/btrfs/volumes.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index 88a337e3d38e..e7d3f7dd18a6 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -5567,6 +5567,8 @@ int btrfs_shrink_device(struct btrfs_device *device=
, u64 new_size)
>                         device->fs_devices->total_rw_bytes +=3D diff;
>                         atomic64_add(free_diff, &fs_info->free_chunk_spac=
e);
>                 }
> +               btrfs_clear_space_info_full(fs_info);
> +               btrfs_update_per_profile_avail(fs_info);
>                 mutex_unlock(&fs_info->chunk_mutex);
>         }
>         return ret;
> --
> 2.56.1
>
>
