Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925181;
	b=oNX3gcj48UGi8ie0MxjoZrpKXjao0YxCVNUhq7o+PdkvxG2uvqVN7Xfzl6f+Wtoo3Mi2
	 OO0yqWV8jHwef2mVgVkBBH8pM99C4mffPjMatM2UaLxWt6ivSSCqP5UNfE7Cixc28VvnW
	 vwh4Cbp/3xmjtgBnCP+s4qxKcfD+0m1SeV2gNcAm55edLPw0xKhciiGYpzeWKloy65Bh2
	 4vl2WaWN4kBZ2rjdaUtwRRyHYDB+fEaXwqbXrSeREX6kxtZRA78wqT33P/HyLZEY+xZ0Y
	 e8P9EYR9l6mlXPh85K/u2tiECPW1AHhKHYcrYgjRlh8Pqgy0EVs5UxDqpT0tnBOLURQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=l7e9YtmC/BFqTQOO+TR2R4AB9xnEBJ92O/+HmXeVaXQ=;
	b=DJneq/LsUpW2AE+uUaeP88YYO7G0IYsSdn9Rs9agdwqSUGRQxcmCYApZqbgu55eKNKtA
	 pYe6ZtPFc7mgv3F0Unjsv5Qsi54wmH1I4w75OQyj4r5LoRbTga7U/NEDdBB1EN7qjgmMf
	 KqDLUBmndfO3ByHJ1ZG6dyBV01VMJ9wx0jDMhANrXth5EuK+0e/tMW6HrTrN7n5aD+R/P
	 NPF99dOX/OcIitJaa3SgB4ntsunzjI3n8dglxTnFoy//fqWol4nRW0YatnB9DOsRQ4K3e
	 F4CdvnwbF5+DaQLKP8VYS1IUJbIXw0PeFNJRhS9N3vaPJZ2W+KkLhoUY6lWBwoOrBtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=KSKeHnQi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="F/QkWO49";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3475606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3475606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=KSKeHnQi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F/QkWO49
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id BF42B1D0015D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:52:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 12:52:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796925179; x=1797011579; bh=l7e9YtmC/B
	FqTQOO+TR2R4AB9xnEBJ92O/+HmXeVaXQ=; b=KSKeHnQi40+EC1xCZukWXlmJus
	ask6Oldqzsa2k2lXOXce9HVuI0u0HXWvLqWfDZ41pWow9a5DeC/mX24tWYLp4Z0b
	w5/OQ0KGIy/vWyvuBC1wE/8L9Lt4LFVecc4mwzWw6d11UuenYKWd0hkw+VkTZ8lW
	gmCLTJW57hkhHv/ozuPiVdtqQ5h4N0UuRK4iz9UfQ+K5/shlBdH8uKjpZuOh4szk
	TrasjCYL6dGSev8xPu56vNH/a1zQIdDhRQ13Gq1D72PUOxvg+x2tc2LgmlRHNdDi
	x92coNfp012kAS6emLftAXk3or+ps3b+6pmcD1aAdLuuTGjQNdz41ldmMMjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796925179; x=1797011579; bh=l7e9YtmC/BFqTQOO+TR2R4AB9xnEBJ92O/+
	HmXeVaXQ=; b=F/QkWO49mtXaGcHie+XVDAzy9o7zyY4OUBgNN3myKaa2Y1LngPN
	+AJ7y3XOUtvVmhRq1HOXTizS7Oc/qIruprZb5LYZ5UADyc+n74YnomeSvlBeIe71
	4tomG2bq8L9he25vHWtYwBftoa1kEZrgW2MfckYeKzJvMnazZO/a/+GCtV8ngl2I
	iBLyeFN7oq+0JTB3NKFp2zFjpIMIbZC+2l+MqA3o0diwfMJ8/XuiCFBGwpVPR73d
	z8RTOR81A4P0DF63SkOv+UPD9PCuEbTr0h7fff81ExYYbrO4W7778s+q6BFljLLk
	LPd481amf+UwAGc8Cjn4PoLbTbY76HMn5xg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796925179; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:kiAw8PsS6XNBXfqZcRnMZMsrb6dhj9zRwLtc2KAlF+Td76A
	5MKGHhcprOoX7ZXFr3dKQnCC2u7pmxgMYXmz07pafcauDgBQRBxtcFPDHYaktQps
	GMJ0e2CEiW72+qOBHdD09FoSg/yX9IwGtLR7aSmU0/3jCvxoZ5n2zC/Nv4HLBz6h
	z7t1nZ8GJjtuxMSX2jMZO5zjruZpu3uBsdWTdS0O85H1hTsmEt8dLWjmhvPuISPW
	Dgf4nkbZ82JuGSRRhvHshdxIgYyRvMLOTUwJ9H9eNyF9ZRTBv2UuYiMJ+BiNxNL1
	leeNUaOuSyhPDHv+9dyU50nHL+2MNR2Acl3OzDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:caIShEmpikETo98vui+LBe+t81OIMwTwYwHMuMpxEtc=:abhM1ix3C0uYB5RnVw6Gv6WPtzpT2KS0gaoosmLoCJ0=;
X-ME-Sender: <xms:--Yaa7cKWdgYaE08ugs3LflVz0SwPZWW9JRzjt7XqdOZyZMX5Q8n1Q>
    <xme:--Yaa3OZ0YgnZ35pczIOnnMfAHJhi_9Nkmte7AhmUaAoF2I2lv55TCixuWMCmwjE6
    _cwpeil5vSAeZ_FeUo9uuK8EQ4fS_cArSXwihQPsX5R85YwuO47ZEun>
X-ME-Received: <xmr:--YaayKeaPV3ZefJ2kzTxKHFUdvgwoZn-Xmm-61FrizmpT-2G7mYBDLR>
X-ME-Proxy-Cause: dmFkZTGuuDQKFfAWLVgItYH07qgJgUuMk4eY6lvFmgAxJWCN9/66kyNPdyLtwgZG2e5ngU
    zmSueEIg7npj9BC/TrhwAYpStZkJDj5Bj8uZP+ToBgmvZhtKdGW0kuSB5pSqn1v54iWpMW
    lM/gshLxXfsMY6rHPGapU/ONdLJecGEgDPyX9GGgDgUHiS41cgr6ztPyOX4pq8KTbUIVF+
    sk1eDR/OqsKHR7HyHkHjXn07BGdNFagQREQWIrBxzsIXXDXTI6a/nw+dq46+l4y9gUhgiu
    pwMnr4sInlrS+oLEtMrzVQODRgHMMhyZbrzOX6sj1AKxg4zQT0vwc3vNWPzij30AvV6iLU
    UKitzYqFSA0jNsdWBMZ8Y1BchvlE2tr7WrVonaQQxboSrwIoJMUfrMUKGmAW3PecZ9SSQz
    nbsYn0wWN374MA2Aux4O+kZtvhpNC0lBbW8/CVYX8q8a9ratiuDsq+5OougM09v/FjcbTV
    TSMBWhAG2iC0AjdZFeTQ1mcOYeqqgU96F6WaXHAVB4x2CXB0enqTceVomM6dsZyB4SLcbr
    bT7bKxjBB6uh07LudRcl/i0aFhKCYCNrfwA7RhnIb4le6zifQzcSt9YAc2L9Z1FeW4N27T
    ng+xIt3+r+MjvRalEgN98s+4EcH4drcbsRA4r0A9DtJsL+x3KwjVzSQmgX0w
X-ME-Proxy: <xmx:--Yaa4Ep0OY5ZAoYKzPShtgjZDDQRIC-Du18z-tYLRFEvTvaw_c4EA>
    <xmx:--Yaa6QPnlYkfrepprOqQusujLfNlJ9PhsDF7HcCZLt-dr2YMcGatQ>
    <xmx:--Yaa0HsISQ2skEvuCUBwkHIYie6FacFeMEgHwQazUd2YQEqL4p8ww>
    <xmx:--Yaa2-wNOLXbP5bFNR_O2UF8KzE2G-rfPcOZHe8SluOidV4_ifj5g>
    <xmx:--Yaa1KHIEwXV2EP9NGXRZcEUCrcVdNlPd3ySVK9zR6oUB8FVJjlASIh>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 12:52:58 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v6 2/2] btrfs: remove device in a single transaction
In-Reply-To: <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
References: <cover.1796883795.git.wqu@suse.com>
 <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
Date: Thu, 10 Dec 2026 09:53:47 -0800
Message-ID: <87mrqdxbro.fsf@bur.io>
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

> Currently btrfs_rm_device() shrinks the device to 0 first, which commits
> a transaction with the device item's total_bytes being 0, then starts
> another transaction to remove the device item:
>
> btrfs_rm_device()
> |-btrfs_shrink_device(new_size = 0)
> | |-btrfs_start_transaction()
> | |-btrfs_update_device()
> | | Now the total bytes is set to 0
> | |
> | \-btrfs_commit_transaction()
> |
> |-btrfs_start_transaction()
> |-btrfs_rm_dev_item()
> \-btrfs_commit_transaction()
>
> If a power loss happened before the second transaction committed, the
> device item will have 0 total_bytes on disk. The user needs to remove
> such empty device again.
>
> And this is the only reason why tree-checker has to accept 0 sized
> device item.

It looks good to me, but I am nervous about this change overall, and am
not sure about the risk vs reward.

This motivation seems thin to me, for such a change which has run into
scary bugs. The pros of carrying on as I see them:
- you have already run through those bugs so now we are wiser
- it is "nice" to remove a sort of unexpected device size 0 state

Is the tree checker accepting 0 sized devices that big a deal? Does this
unification of shrink-undoing buy us something else?

>
> To fix the window, let btrfs_shrink_device() skip the final device update
> transaction, which is what writes the 0 total_bytes.  And let the caller,
> btrfs_rm_device() to do the device update and dev item removal in one
> transaction.
>
> There are some extra changes to support it:
>
> - Add two undo_* parameters to btrfs_shrink_device()
>   The new parameters, @undo_old_size and @undo_free_chunk_space_diff are
>   utilized for the caller to revert the shrink if something went wrong.
>
>   And only btrfs_rm_device() will pass those two parameters.
>
> - Do extra revert inside btrfs_rm_device()
>   If the shrink to zero succeeded but later we failed to start a
>   transaction, we need to revert the device to the old size.
>

I don't *really* want to "regress" this fancy undo behavior, but
generally don't we handle undoing broken intermediate states by just
using a transaction and aborting it on a failure in an invalid
intermediate state? There are many places where we could build
arbitrarily fancy in-memory undos and don't, I guess is my point.

If you want the shrink + remove to be disk atomic why not put them in
one txn? The relocation is done in many transactions? Then maybe we
could put the final remove work in the final shrink transaction? I
suppose that would require ugly wiring of the final transaction out to
the removing caller context?

just my 2c.

>
> - Still commit the transaction at the end of btrfs_shrink_device()
>   The commit flushes the pending changes, following the chunk relocation
>   behavior, so that nothing in the transaction refers to the device.
>
>   The device item and the super block total_bytes are not changed by
>   that commit, so the 0 sized device item is never committed.
>
> - Avoid race with fsync() -> write_all_supers()
>   There are two possible races:
>
>   * Changing BTRFS_DEV_STATE_IN_FS_METADATA without protection
>     This can make write_all_supers() to skip wait of a submitted write.
>
>   * For failed super block writes, submitted writes are not properly
>     waited
>
>   Both cases can lead to the super block write endio to be executed
>   after the device is freed.
>
>   To avoid race:
>
>   * Set clear BTRFS_DEV_STATE_IN_FS_METADATA bit with device_list_mutex
>     held
>
>   * Always wait all super devices before unlock device_list_mutex in
>     write_all_supers()
>
>   This ensures the deleted device won't have its super block submitted,
>   and any submitted super writes will end before unlocking
>   device_list_mutex, close the race with btrfs_rm_device().
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/disk-io.c | 39 ++++++++++++++-------
>  fs/btrfs/ioctl.c   |  2 +-
>  fs/btrfs/volumes.c | 87 +++++++++++++++++++++++++++++++++++++++-------
>  fs/btrfs/volumes.h |  3 +-
>  4 files changed, 104 insertions(+), 27 deletions(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index a7d81d04c773..077d796faa13 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4047,6 +4047,26 @@ static int wait_dev_supers(struct btrfs_device *device, int max_mirrors)
>  	return errors < i ? 0 : -1;
>  }
>  
> +static int wait_all_dev_supers(struct btrfs_fs_info *fs_info, int max_mirrors)
> +{
> +	struct btrfs_device *dev;
> +	int total_errors = 0;
> +
> +	lockdep_assert_held(&fs_info->fs_devices->device_list_mutex);
> +
> +	list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list) {
> +		if (unlikely(!dev->bdev))
> +			continue;
> +		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_state) ||
> +		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state))
> +			continue;
> +
> +		if (unlikely(wait_dev_supers(dev, max_mirrors)))
> +			total_errors++;
> +	}
> +	return total_errors;
> +}
> +
>  /*
>   * endio for the write_dev_flush, this will wake anyone waiting
>   * for the barrier when it is done
> @@ -4261,6 +4281,12 @@ int write_all_supers(struct btrfs_trans_handle *trans)
>  			total_errors++;
>  	}
>  	if (unlikely(total_errors > max_errors)) {
> +		/*
> +		 * A failed write_dev_supers() may still have a bio in flight,
> +		 * which references the device. Wait for it before the device
> +		 * can be removed and freed once the mutex is dropped.
> +		 */
> +		wait_all_dev_supers(fs_info, max_mirrors);
>  		mutex_unlock(&fs_info->fs_devices->device_list_mutex);
>  
>  		/* FUA is masked off if unsupported and can't be the reason */
> @@ -4269,18 +4295,7 @@ int write_all_supers(struct btrfs_trans_handle *trans)
>  		return -EIO;
>  	}
>  
> -	total_errors = 0;
> -	list_for_each_entry(dev, head, dev_list) {
> -		if (unlikely(!dev->bdev))
> -			continue;
> -		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_state) ||
> -		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state))
> -			continue;
> -
> -		ret = wait_dev_supers(dev, max_mirrors);
> -		if (unlikely(ret))
> -			total_errors++;
> -	}
>

I think it would be reasonable to just lift this up above the
if (total_errors > max_errors) check and handle total_errors with max()
or something like that? Just to make it clear that we should wait on dev
supers no matter what after writing them all.

> +	total_errors = wait_all_dev_supers(fs_info, max_mirrors);
>  	mutex_unlock(&fs_info->fs_devices->device_list_mutex);
>  	if (unlikely(total_errors > max_errors)) {
>  		btrfs_abort_transaction(trans, -EIO);
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index c85f874bfe06..2ff3f169f984 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -1177,7 +1177,7 @@ static noinline int btrfs_ioctl_resize(struct file *file,
>  		ret = btrfs_grow_device(trans, device, new_size);
>  		btrfs_commit_transaction(trans);
>  	} else if (new_size < old_size) {
> -		ret = btrfs_shrink_device(device, new_size);
> +		ret = btrfs_shrink_device(device, new_size, NULL, NULL);
>  	} /* equal, nothing need to do */
>  
>  	if (ret == 0 && new_size != old_size)
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a6..f2a1e4f51678 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -2348,6 +2348,25 @@ int btrfs_remove_dev_stat_item(struct btrfs_trans_handle *trans, u64 devid)
>  	return 0;
>  }
>  
> +static void undo_shrink_device(struct btrfs_device *device, u64 old_size,
> +			       u64 free_chunk_space_diff)
> +{
> +	struct btrfs_fs_info *fs_info = device->fs_info;
> +	u64 diff;
> +
> +	mutex_lock(&fs_info->chunk_mutex);
> +	diff = round_down(old_size - btrfs_device_get_total_bytes(device),
> +			  fs_info->sectorsize);
> +	btrfs_device_set_total_bytes(device, old_size);
> +	if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
> +		device->fs_devices->total_rw_bytes += diff;
> +		atomic64_add(free_chunk_space_diff, &fs_info->free_chunk_space);
> +	}
> +	btrfs_clear_space_info_full(fs_info);
> +	btrfs_update_per_profile_avail(fs_info);
> +	mutex_unlock(&fs_info->chunk_mutex);
> +}
> +
>  int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>  		    struct btrfs_dev_lookup_args *args,
>  		    struct file **bdev_file)
> @@ -2357,6 +2376,10 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>  	struct btrfs_fs_devices *cur_devices;
>  	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
>  	u64 num_devices;
> +	u64 old_total;
> +	u64 old_size;
> +	u64 free_chunk_space_diff;
> +	u64 diff;
>  	int ret = 0;
>  	bool free_cur_devices = false;
>  
> @@ -2414,16 +2437,30 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>  		mutex_unlock(&fs_info->chunk_mutex);
>  	}
>  
> -	ret = btrfs_shrink_device(device, 0);
> +	ret = btrfs_shrink_device(device, 0, &old_size,
> +				  &free_chunk_space_diff);
>  	if (ret)
>  		goto error_undo;
>  
>  	trans = btrfs_start_transaction(fs_info->chunk_root, 0);
>  	if (IS_ERR(trans)) {
>  		ret = PTR_ERR(trans);
> +		undo_shrink_device(device, old_size, free_chunk_space_diff);
>  		goto error_undo;
>  	}
>  
> +	/*
> +	 * btrfs_shrink_device() didn't touch the super block total_bytes, do it
> +	 * in the same transaction removing the device item.
> +	 */
> +	mutex_lock(&fs_info->chunk_mutex);
> +	old_total = btrfs_super_total_bytes(fs_info->super_copy);
> +	diff = round_down(old_size, fs_info->sectorsize);
> +	WARN_ON(diff > old_total);
> +	btrfs_set_super_total_bytes(fs_info->super_copy,
> +			round_down(old_total - diff, fs_info->sectorsize));
> +	mutex_unlock(&fs_info->chunk_mutex);
> +
>  	ret = btrfs_rm_dev_item(trans, device);
>  	if (unlikely(ret)) {
>  		/* Any error in dev item removal is critical */
> @@ -2445,7 +2482,18 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>  			bdev_allow_freeze(device->bdev);
>  		return ret;
>  	}
> +	/*
> +	 * Clear the bit under device_list_mutex, so that a concurrent
> +	 * write_all_supers() from fsync sees the same state in both its submit
> +	 * and wait loops.
> +	 *
> +	 * This must be done before btrfs_scrub_cancel_dev(): scrub refuses
> +	 * to start on a device without IN_FS_METADATA, otherwise a new scrub
> +	 * could start between the cancel and the bit clearing.
> +	 */
> +	mutex_lock(&fs_devices->device_list_mutex);
>  	clear_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &device->dev_state);
> +	mutex_unlock(&fs_devices->device_list_mutex);
>  	btrfs_scrub_cancel_dev(device);
>  
>  	/*
> @@ -2538,6 +2586,8 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>  		list_add(&device->dev_alloc_list,
>  			 &fs_devices->alloc_list);
>  		device->fs_devices->rw_devices++;
> +		/* The dev is added back for allocation, clear full flag. */
> +		btrfs_clear_space_info_full(fs_info);
>  		btrfs_update_per_profile_avail(fs_info);
>  		mutex_unlock(&fs_info->chunk_mutex);
>  	}
> @@ -5366,8 +5416,15 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_info)
>   * shrinking a device means finding all of the device extents past
>   * the new size, and then following the back refs to the chunks.
>   * The chunk relocation code actually frees the device extent
> + *
> + * If @undo_old_size and @undo_free_chunk_space_diff are not NULL, the caller is
> + * going to remove the device and must have @new_size as 0.  In that case the
> + * on-disk device item and the super block total_bytes are not updated, the
> + * caller is responsible to do that in the same transaction that removes the
> + * device item.
>   */
> -int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
> +int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
> +			u64 *undo_old_size, u64 *undo_free_chunk_space_diff)
>  {
>  	struct btrfs_fs_info *fs_info = device->fs_info;
>  	struct btrfs_root *root = fs_info->dev_root;
> @@ -5526,6 +5583,19 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
>  	}
>  
>  	/* Shrinking succeeded, else we would be at "done". */
> +	if (undo_old_size) {
> +		ASSERT(new_size == 0);
> +		ASSERT(undo_free_chunk_space_diff);
> +		*undo_old_size = old_size;
> +		*undo_free_chunk_space_diff = free_diff;
> +		/*
> +		 * Flush all pending changes, like the chunk relocation, so that
> +		 * nothing in the transaction refers to the device anymore.
> +		 */
> +		ret = btrfs_commit_current_transaction(root);
> +		goto done;
> +	}
> +
>  	trans = btrfs_start_transaction(root, 0);
>  	if (IS_ERR(trans)) {
>  		ret = PTR_ERR(trans);
> @@ -5560,17 +5630,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
>  	}
>  done:
>  	btrfs_free_path(path);
> -	if (ret) {
> -		mutex_lock(&fs_info->chunk_mutex);
> -		btrfs_device_set_total_bytes(device, old_size);
> -		if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
> -			device->fs_devices->total_rw_bytes += diff;
> -			atomic64_add(free_diff, &fs_info->free_chunk_space);
> -		}
> -		btrfs_clear_space_info_full(fs_info);
> -		btrfs_update_per_profile_avail(fs_info);
> -		mutex_unlock(&fs_info->chunk_mutex);
> -	}
> +	if (ret)
> +		undo_shrink_device(device, old_size, free_diff);
>  	return ret;
>  }
>  
> diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
> index 3ccb0e0a271e..231f3ca37d67 100644
> --- a/fs/btrfs/volumes.h
> +++ b/fs/btrfs/volumes.h
> @@ -773,7 +773,8 @@ int btrfs_grow_device(struct btrfs_trans_handle *trans,
>  		      struct btrfs_device *device, u64 new_size);
>  struct btrfs_device *btrfs_find_device(const struct btrfs_fs_devices *fs_devices,
>  				       const struct btrfs_dev_lookup_args *args);
> -int btrfs_shrink_device(struct btrfs_device *device, u64 new_size);
> +int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
> +			u64 *undo_old_size, u64 *undo_free_chunk_space_diff);
>  int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *path);
>  struct file *btrfs_open_device_deny_freeze(struct btrfs_fs_info *fs_info,
>  					   const char *path);
> -- 
> 2.56.1
