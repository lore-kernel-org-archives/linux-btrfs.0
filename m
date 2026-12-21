Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873546;
	b=WqX/3rgrEXQEtp6XuQ9UiyTvydEg8CmdIlWvjhlRLPV4wnfvzs7KKWNaoqal4HJbWkV9
	 AKjGCwu8AY/cpacBZgBnS+sZKw44bhU8nSCXExwbIBZquReMbDVKISq6iFgUHWdNZ2V75
	 rNCwMffaC9mgq96AAVIZkYjWcXJcxRF1mQYHreey998pUOLnud6D/2aRalE3oAwp0eIh9
	 /nYYoL3JC/qOEApYE1lDdDbEnWxJCPC8/4JOfcl7YnW7wTghY30+oLFvg5/9ZO+q7tlQv
	 crqK2jjg6/ywHBb71HNOx2r6m2eYpyWJFOKLJymKm2lTYC6hcwY98svBR4jcgfVOnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873546;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=rpfKolLpgRdXc/1l9uZtj23/6GwO5G1UhotSH9bMWus=;
	b=fC0LPwOqd/Yd/OqFawYBHQWR1rE72XnlJRB9NCKhRqOPlVxZHTag6zhygRzbnVm29o7P
	 eaN6HJbxMmkxFa2RCAbDaB50vj2nwE08edtpsUuXF9ruZdyijxSJl5ILGTZa8UX7wmAOK
	 B8wU4jzsiXQND2QgMaNU0PhB3I+ozRYk4P16SuKHpSaX3k/QkFeZ7yZLa/KP6Lotyhwag
	 lam7qp4AT949KZ+liJJzLwXmXEmITgWAnDPOtCjfD2cNMYOKqghm5SycpeakzsmeH+gyC
	 2KUgckqVkblfUoUBjzyT9cvyVAlifuJyHtgJLgCwSrPatjlyOLlbzCCdeUz+1K06Inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=uo4eH49m;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iXRkj0ZI;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1EF606C896
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 17:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1EF606C896
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=uo4eH49m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iXRkj0ZI
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id C4D01EC0488
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:19:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 12:19:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797873545; x=1797959945; bh=rpfKolLpgR
	dXc/1l9uZtj23/6GwO5G1UhotSH9bMWus=; b=uo4eH49mrkNfU8D0bIs3+UmPvO
	ARzPUTaLKyLS6JKDvc9mSt/aagMS/xwJlYR9cZ3+VXW2y9D6FmzIEohkhERULaB4
	wbTXz2U6Ce3gPXDE3oqyeExSrylccMskrji+gkjEloOWHUxZUjXcgGGu6v5vAVhI
	qc9H1cwFVN32LnZHny8/kYfLYPHcIzp6vnKTJ5/gdzUVMUQd8OU7akZZulJ2akJP
	IEzPhq2c4PNTGxpciAYVJtaesx5rHQLpASHwSyyB8vgDtwScQ0xBb0How+dPz82V
	Er8ftZFZlXgK17j9217BDYw/8zWsILB86/05/Hpwcq4mdPJ5lT+oJKgCjRZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797873545; x=1797959945; bh=rpfKolLpgRdXc/1l9uZtj23/6GwO5G1Uhot
	SH9bMWus=; b=iXRkj0ZIw7V+IjWbnhbOi0pDA4K2DjCrklPAZS4pooWXBkKFQ4j
	KfNusKF3ftklbDMAQWRLweSQ4KqEHHq/vadnqQYZTnMj2hJFRZWj94oXl8QV4q7D
	qs70hfiwt6UDuEIy/vXwOKvdnZ+g+U+6bN3PzawTrkUvLKj/pQOzM3796bCkIbRG
	z0hZXOw96idzcM+YrZPmzF6l6Ubomh8T3+fUyk3EBNvliwjT14nTyag3fPEeZkiV
	EFFs9ikoYlViqWfWX9gJ0XgkOagCZ/n1LoY8K9ECErOyUWiF+dWVL/Oy5u54xhn7
	vCCTb2nGP1Ntbtwe1Y8nSVueEz3J4g19Y2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797873545; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:ZJKLOLXHOGYvqCCKu+eIziX0ntS+nJNB8mydYdxYK0e0aOA
	bC/Y2DhKKSaDMs5uzHpjrEQWJSX7EJvJdMn/5G2T5NI6I0tmK1tuS/jcIJWL/J9J
	doCjywrw/76R3FqlgkyyuxUv7vc980ogW5keDz59hK8kawUHOcH2I2n2kSUQ1osA
	4uXWSgi7O/8A2lKzmgoGdNqiRHmZ6yr8yWlwzz0m+Nyd16p3xTQsYHPQjGqrm91G
	v1Vxb0vdrmcveCQhCMutdvxQNJUTA8NG7cBzlwDSHNzpaRlUELAfYeABU70l00vd
	p34LoHgZMM6T7CUq+nUyze5xzFR7Q7QOBAXNbwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:z5F3gIUeF2aGNv+6oyG/aKP9kUg9K1RCorvgTsIdawE=:xGRKRVz/GPhL0h7SfFPrBqeAX59zYndc3nzQjK/9uvw=;
X-ME-Sender: <xms:iV8pa6rNRd16prqwgKsJhsqfh6V1WEq1rh3aBBvylLcTlA6TYBcE3Q>
    <xme:iV8pa-rsyspr1_zdgOWZQULNl_HOXY4pLFHj_Pe0c34FhswSphmi5uLjGWsckUhwA
    MSEjGT17LY9-at1c6X5rLwL8JtJPRPRG8dJXed7a6TX8qAfSWeMTIc>
X-ME-Received: <xmr:iV8pa80RQjG1jlyfx2QwR9Srn9V-c0kilQ5aMp9VdNJ-O6arAj9VULRe>
X-ME-Proxy-Cause: dmFkZTFpsfO6VFOvwkRwlvQt9Cv8lQ2+NOuttOCWG3fK2MJdGbb6pbgqNkl832FfVrq2I0
    1keP4x1WFacAZbZQMhy9iYxSw5ZwD8ZEF+Db+nIAPHzX5FTCgAdDCd1HM3/O0AtVFbi8SF
    yO7GvEYjsE7ss8jWtCVVFOMuScp6/j1znDiPsn+9WZ2okr0hmr5YUekdNQEH7rrhCz7pBH
    OLrC6oGOxTHlhBJ+Nfjr/Db1R2ItHPYq0qCaAvAMkFxqYf0h5B0QaTbk8x5lGKw5C8sa0M
    u9Cbb3Du2iNIgb9PBUaMv8oWasMrFid/OOFhWwSCP/yqoGP2i6GspCfkeKi6fL5bWdZVE1
    O8L/C2Zwq92KIJ0H7dZli+qLDKovR+81fQ1OcFuVIus428hmsZHLqaeqTG6ZTzsMj1gagx
    5cGOHv5BxNK/A1v6CLHQFJhsmpm8WetZ5vlDjyWOjzVSDyUWZaxfY18STUzObZGU87WtJX
    SOf+mGEjKA64hwYehErEo8KFSRAlockH5qMzrV7jyd5q/iKyG4cZDqNZGaoTpnzMTn+MNX
    WwAlHli51sWZS4VDGooaKBKjuCnZtA+Vej/8YXQX1LgKwHTJ3uMxKbfEZimuNPUp3nfzYJ
    MG1M0SpLb1t7GC0BNHqkjDf2CKP6iV6Cj17FX4uHXiX0+M8gDS+bWVqh9/zw
X-ME-Proxy: <xmx:iV8pa1AL9qvXq8CbdtfsWqhVh7yCve2GPpKAW3bjc3Upoox_qE-nJA>
    <xmx:iV8pa8cuc_1KE2ngZA8oonurhQgwdxhf475qUZ8nCwUvjF--4IZEaA>
    <xmx:iV8payigHbVCWXZ1OIlnA5OHxqvP0WR9i0BgKtkzlwO-ypDyvVGyTg>
    <xmx:iV8pa8rT9ev6T83IzTGGbESGWUqoqKnLNuZO0QDMEX3fk5f7wCXIHA>
    <xmx:iV8pax0-do1IlWwPyePuByKqKy8WjuqF8uTUaZDVHkqnizPWcZKTyp0t>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:19:05 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: tree-checker: add size check for
 btrfs_dev_replace_item
In-Reply-To: <343e25636aa8bef759ff1d82adb996a77bec7a8e.1797843899.git.wqu@suse.com>
References: <343e25636aa8bef759ff1d82adb996a77bec7a8e.1797843899.git.wqu@suse.com>
Date: Mon, 21 Dec 2026 09:19:34 -0800
Message-ID: <875wwmy2jd.fsf@bur.io>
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

> Since the introduction of the structure in commit a2bff64025d7 ("Btrfs:
> introduce a btrfs_dev_replace_item type"), its size has never changed,
> despite a comment mentioning it can be expanded.
>
> Add new checks to dev replace items:
>
> - Key objectid/offset check
>   Both should be zero.
>
> - Item size check
>   The structure size has never changed. So the item size should always
>   be a fixed value.
>
>   This will also replace two existing runtime checks, so runtime callers
>   can just use ASSERT() to compare the size.
>
>   For future expansion, one should introduce a dedicated incompatible bit.
>
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog:
> v2:
> - Remove the dead check for smaller replace item in
>   btrfs_run_dev_replace()
>   Since we have no history of smaller dev replace item, and all replace
>   item size is already checked by tree-checker, we should never need to
>   delete the old item.
>
>   Replace the whole block with a simple ASSERT().
>
> - Update the commit message about the compatibility change in the future
>   It will require an incompatible flag instead of compatible one.
> ---
>  fs/btrfs/dev-replace.c          | 35 +++++----------------------------
>  fs/btrfs/tree-checker.c         | 24 ++++++++++++++++++++++
>  include/uapi/linux/btrfs_tree.h |  6 ++++--
>  3 files changed, 33 insertions(+), 32 deletions(-)
>
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index d666862f3623..a7aad9fea42f 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -94,7 +94,6 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
>  	key.offset = 0;
>  	ret = btrfs_search_slot(NULL, dev_root, &key, path, 0, 0);
>  	if (ret) {
> -no_valid_dev_replace_entry_found:
>  		/*
>  		 * We don't have a replace item or it's corrupted.  If there is
>  		 * a replace target, fail the mount.
> @@ -127,12 +126,7 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
>  	item_size = btrfs_item_size(eb, slot);
>  	ptr = btrfs_item_ptr(eb, slot, struct btrfs_dev_replace_item);
>  
> -	if (item_size != sizeof(struct btrfs_dev_replace_item)) {
> -		btrfs_warn(fs_info,
> -			"dev_replace entry found has unexpected size, ignore entry");
> -		goto no_valid_dev_replace_entry_found;
> -	}
> -
> +	ASSERT(item_size == sizeof(struct btrfs_dev_replace_item));
>  	src_devid = btrfs_dev_replace_src_devid(eb, ptr);
>  	dev_replace->cont_reading_from_srcdev_mode =
>  		btrfs_dev_replace_cont_reading_from_srcdev_mode(eb, ptr);
> @@ -369,7 +363,7 @@ int btrfs_run_dev_replace(struct btrfs_trans_handle *trans)
>  	if (!path)
>  		return -ENOMEM;
>  
> -	ret = btrfs_search_slot(trans, dev_root, &key, path, -1, 1);
> +	ret = btrfs_search_slot(trans, dev_root, &key, path, 0, 1);
>  	if (ret < 0) {
>  		btrfs_warn(fs_info,
>  			   "error %d while searching for dev_replace item!",
> @@ -377,28 +371,9 @@ int btrfs_run_dev_replace(struct btrfs_trans_handle *trans)
>  		return ret;
>  	}
>  
> -	if (ret == 0 &&
> -	    btrfs_item_size(path->nodes[0], path->slots[0]) < sizeof(*ptr)) {
> -		/*
> -		 * need to delete old one and insert a new one.
> -		 * Since no attempt is made to recover any old state, if the
> -		 * dev_replace state is 'running', the data on the target
> -		 * drive is lost.
> -		 * It would be possible to recover the state: just make sure
> -		 * that the beginning of the item is never changed and always
> -		 * contains all the essential information. Then read this
> -		 * minimal set of information and use it as a base for the
> -		 * new state.
> -		 */
> -		ret = btrfs_del_item(trans, dev_root, path);
> -		if (ret != 0) {
> -			btrfs_warn(fs_info,
> -				   "delete too small dev_replace item failed %d!",
> -				   ret);
> -			return ret;
> -		}
> -		ret = 1;
> -	}
> +	if (ret == 0)
> +		ASSERT(btrfs_item_size(path->nodes[0], path->slots[0]) ==
> +		       sizeof(*ptr));
>  
>  	if (ret == 1) {
>  		/* need to insert a new item */
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index 6ad9fbe7bfdd..07f51cd2f300 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -2524,6 +2524,27 @@ static int check_free_space_bitmap(struct extent_buffer *leaf,
>  	return 0;
>  }
>  
> +static int check_replace_item(struct extent_buffer *leaf,
> +			      struct btrfs_key *key, int slot)
> +{
> +	struct btrfs_dev_replace_item *ri;
> +
> +	if (unlikely(key->objectid != 0 || key->offset != 0)) {
> +		generic_err(leaf, slot,
> +	"invalid key objectid/offset, has objectid %llu offset %llu expect 0/0",
> +			    key->objectid, key->offset);
> +		return -EUCLEAN;
> +	}
> +
> +	if (unlikely(btrfs_item_size(leaf, slot) != sizeof(*ri))) {
> +		generic_err(leaf, slot,
> +		"invalid item size for dev replace item, has %u expect %zu",
> +			    btrfs_item_size(leaf, slot), sizeof(*ri));
> +		return -EUCLEAN;
> +	}
> +	return 0;
> +}
> +
>  /*
>   * Common point to switch the item-specific validation.
>   */
> @@ -2612,6 +2633,9 @@ static enum btrfs_tree_block_status check_leaf_item(struct extent_buffer *leaf,
>  	case BTRFS_REMAP_BACKREF_KEY:
>  		ret = check_remap_key(leaf, key, slot);
>  		break;
> +	case BTRFS_DEV_REPLACE_KEY:
> +		ret = check_replace_item(leaf, key, slot);
> +		break;
>  	}
>  
>  	if (unlikely(ret))
> diff --git a/include/uapi/linux/btrfs_tree.h b/include/uapi/linux/btrfs_tree.h
> index 47ee52859b45..28229a19ee24 100644
> --- a/include/uapi/linux/btrfs_tree.h
> +++ b/include/uapi/linux/btrfs_tree.h
> @@ -1144,8 +1144,10 @@ struct btrfs_dev_stats_item {
>  
>  struct btrfs_dev_replace_item {
>  	/*
> -	 * grow this item struct at the end for future enhancements and keep
> -	 * the existing values unchanged
> +	 * Grow this item struct at the end for future enhancements and keep
> +	 * the existing values unchanged.
> +	 * A new flag is required to expand the structure, otherwise larger
> +	 * item will be rejected by tree-checker.
>  	 */
>  	__le64 src_devid;
>  	__le64 cursor_left;
> -- 
> 2.56.1
