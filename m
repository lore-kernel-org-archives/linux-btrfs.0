Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608204;
	b=IyL7BDxvdyA7nUr76iGv2sRUhHlMuxmOJJhE5u25SXKqsK91HocINLi9nnmQbOs09SYJ
	 9ozDH+h67MFsz1GSRFTYf7wfjjsUobPDuSnIRM9gduA7qgswzMod4kfKwiwVND8cN6u5d
	 G26VKgmfdRAqBH5/5U8XxeQg5xlBAP3pKef4nCvqdGNp9MTnycZuLzmE/ojeFUcUgVM2N
	 GZu0mYhyzt+c+XGFOtRUVfzW+7cNBzNHA2n0Uu7noA7MYUOvcJrJsAtqmnaAnidwi1lQm
	 a3FQRH5KzTcZCQ6g0WWGFy5qROAcu4SM1mNBgRXtLfpIryLe1ZQi/GAp5XLVA/uRs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0pJol9OjrzpU7EngnaV9Dmyy4+vCfK3j0Z3DW4lXGrI=;
	b=pIE50UH8CR8/sXWYb3UykHmQKvsgM94SGSFDLU+2iXVW7m38HgAavWZgUA5ZFzr+EB2R
	 Qja0H9UJqA/xXCoko5U1E1BiTpRC60KrcfuMSRnIFHlqL9Y7ZVLqHvrKxJzUuNppt+G5U
	 D0xSEdyJt6SDm7OGq98PLlzfZlat59WnEoUz9uv9GsFjbJhP9Gz6Uj9DwSsdPN/PQN1iA
	 n37TLysmFjsMlOeqFNhyVgHGF/7bfEz8im1t6mAXIArN+DfilPVpQEg6oikPHFyOw1obB
	 4dgyeTCM2R5t5Y/Kj1jl7f8Z7RvDfvK+YgT2sodx1PguVY23+UJjqnFPOCPXv11Q1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIhJe1as;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61765606A32E;
	Fri, 18 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIhJe1as
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3AC1F000DB;
	Fri, 18 Dec 2026 15:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608204;
	bh=0pJol9OjrzpU7EngnaV9Dmyy4+vCfK3j0Z3DW4lXGrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IIhJe1as2BIy5Zgj2Kkix55o4SKMW/dKMez1Xb69lLtmBGRWvDdRZgGYtLRB71dXq
	 3TEXGQBDQHCSZ6ZPdvded8oUI6aVQXA5Kz4JLrWj3Rj7EGfWGk6jKr3kg8BfiAZSHu
	 xV9SBjVMZAIoSn/oKFM6ai44vVFqarl/mw8RzSjzkJ6TPPqOdtuHfZ5gPjsVnm/myt
	 bdaofpSqbyr12I9eDob803HNfgGAtIZVRaKMbsRtS7aH+RZlmFbdEZuv6K6jtNAESk
	 0gmQ4hTU2pE0hifQ5dPlAsbPOCK4BFyPkRHk8+1v+xlUcR6Q4trZN6rWbsCN9sMZl4
	 EhNa7kjKmnm9Q==
Date: Fri, 18 Dec 2026 23:36:39 +0800
From: Zorro Lang <zlang@kernel.org>
To: fdmanana@kernel.org
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH] btrfs: test rename exchange with subvolume stubs
Message-ID: <ayVR-y5u8jG8mPh2@zlang-mailbox>
Mail-Followup-To: fdmanana@kernel.org, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>
References: <35ae48a4921b42b89843f00b24608eba25f4647b.1795799439.git.fdmanana@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <35ae48a4921b42b89843f00b24608eba25f4647b.1795799439.git.fdmanana@suse.com>

On Fri, Nov 27, 2026 at 05:11:21PM +0000, fdmanana@kernel.org wrote:
> From: Filipe Manana <fdmanana@suse.com>
> 
> Test rename exchange using subvolume stubs found in snapshots.
> These operations should fail and the filesystem should continue in RW
> mode (no transaction aborts happened).
> 
> This exercises a bug in btrfs that is fixed by the patch:
> 
>   btrfs: reject rename exchange operations with subvolume stubs
> 
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---

Looks good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/btrfs/365     | 49 +++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/365.out |  5 +++++
>  2 files changed, 54 insertions(+)
>  create mode 100755 tests/btrfs/365
>  create mode 100644 tests/btrfs/365.out
> 
> diff --git a/tests/btrfs/365 b/tests/btrfs/365
> new file mode 100755
> index 00000000..5d493451
> --- /dev/null
> +++ b/tests/btrfs/365
> @@ -0,0 +1,49 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 SUSE S.A.  All Rights Reserved.
> +#
> +# FS QA Test 365
> +#
> +# Test rename exchange using subvolume stubs found in snapshots.
> +# These operations should fail and the filesystem should continue in RW mode (no
> +# transaction aborts happened).
> +#
> +. ./common/preamble
> +_begin_fstest auto quick rename subvol snapshot
> +
> +. ./common/renameat2
> +
> +_require_renameat2 exchange
> +_require_scratch
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: reject rename exchange operations with subvolume stubs"
> +
> +_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
> +_scratch_mount
> +
> +_btrfs subvolume create $SCRATCH_MNT/subvol
> +_btrfs subvolume create $SCRATCH_MNT/subvol/inner_subvol
> +
> +mkdir $SCRATCH_MNT/subvol/dir
> +touch $SCRATCH_MNT/subvol/file
> +
> +_btrfs subvolume snapshot $SCRATCH_MNT/subvol $SCRATCH_MNT/snap
> +
> +# Source is a directory, destination is subvolume stub, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/dir $SCRATCH_MNT/snap/inner_subvol
> +
> +# Source is a file, destination is subvolume stub, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/file $SCRATCH_MNT/snap/inner_subvol
> +
> +# Source is a subvolume stub, destination is directory, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/inner_subvol $SCRATCH_MNT/snap/dir
> +
> +# Source is a subvolume stub, destination is file, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/inner_subvol $SCRATCH_MNT/snap/file
> +
> +# Test that the filesystem did not turn into RO mode due to a transaction abort.
> +touch $SCRATCH_MNT/foo
> +
> +# success, all done
> +_exit 0
> diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
> new file mode 100644
> index 00000000..390f4458
> --- /dev/null
> +++ b/tests/btrfs/365.out
> @@ -0,0 +1,5 @@
> +QA output created by 365
> +Operation not permitted
> +Operation not permitted
> +Operation not permitted
> +Operation not permitted
> -- 
> 2.53.0
> 
> 
